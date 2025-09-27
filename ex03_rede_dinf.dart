import 'dart:io';
import 'dart:convert';
import 'dart:math';

class Edge {
  int u, v;
  double weight;
  Edge(this.u, this.v, this.weight);
}

class UnionFind {
  List<int> parent, rank;
  
  UnionFind(int n) : parent = List.generate(n, (i) => i), rank = List.filled(n, 0);
  
  int find(int x) {
    if (parent[x] != x) {
      parent[x] = find(parent[x]);
    }
    return parent[x];
  }
  
  bool union(int x, int y) {
    int px = find(x), py = find(y);
    if (px == py) return false;
    
    if (rank[px] < rank[py]) {
      parent[px] = py;
    } else if (rank[px] > rank[py]) {
      parent[py] = px;
    } else {
      parent[py] = px;
      rank[px]++;
    }
    return true;
  }
}

void main() {
  String? line;
  while ((line = stdin.readLineSync(encoding: utf8)) != null) {
    if (line!.trim().isEmpty) continue;
    
    final n = int.parse(line.trim());
    if (n == 0) break;
    
    List<List<int>> points = [];
    for (int i = 0; i < n; i++) {
      final coords = stdin.readLineSync(encoding: utf8)!.trim().split(RegExp(r'\s+'));
      points.add([int.parse(coords[0]), int.parse(coords[1])]);
    }
    
    // Criar todas as arestas
    List<Edge> edges = [];
    for (int i = 0; i < n; i++) {
      for (int j = i + 1; j < n; j++) {
        double dist = sqrt(pow(points[i][0] - points[j][0], 2) + pow(points[i][1] - points[j][1], 2));
        edges.add(Edge(i, j, dist));
      }
    }
    
    // Algoritmo de Kruskal
    edges.sort((a, b) => a.weight.compareTo(b.weight));
    UnionFind uf = UnionFind(n);
    double totalCost = 0.0;
    
    for (Edge edge in edges) {
      if (uf.union(edge.u, edge.v)) {
        totalCost += edge.weight;
      }
    }
    
    print(totalCost.toStringAsFixed(2));
  }
}