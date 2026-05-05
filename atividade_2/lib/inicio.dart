import 'package:flutter/material.dart';
import 'package:wolt_modal_sheet/wolt_modal_sheet.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';

class Inicio extends StatefulWidget {
  const Inicio({super.key});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
    bool mostrarTarefas = false;
    bool mostrarTarefas2 = false;
    bool mostrarTarefas3 = false;
    bool mostrarTarefas4 = false;
    bool mostrarTarefas5 = false;

    void abrirTarefas(BuildContext context) {
  WoltModalSheet.show(
    context: context,
    pageListBuilder: (context) => [
      WoltModalSheetPage(
        child: Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text('Tarefa 1'),
                onTap: () {
                  setState(() { mostrarTarefas = true; });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text('Tarefa 2'),
                onTap: () {
                  setState(() { mostrarTarefas2 = true; });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text('Tarefa 3'),
                onTap: () {
                  setState(() { mostrarTarefas3 = true; });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text('Tarefa 4'),
                onTap: () {
                  setState(() { mostrarTarefas4 = true; });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text('Tarefa 5'),
                onTap: () {
                  setState(() { mostrarTarefas5 = true; });
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

void editarTarefa(BuildContext context) {
    WoltModalSheet.show(
      context: context,
      pageListBuilder: (modalContext) => [
        SliverWoltModalSheetPage(
          topBarTitle: Text("Editar Tarefa"),
          isTopBarLayerAlwaysVisible: true,
          trailingNavBarWidget: IconButton(
            icon: Icon(Icons.close),
            onPressed: Navigator.of(modalContext).pop,
          ),
          mainContentSliversBuilder: (context) => [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Título"),
                    SizedBox(height: 8),
                    TextField(
                      decoration: InputDecoration(
                        labelText: "Editar tarefa",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text("Descrição"),
                    SizedBox(height: 8),
                    TextField(
                      maxLines: 3,
                      decoration: InputDecoration(
                        labelText: "Editar descrição da tarefa",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title: Text('Confirmar a Edição'),
                                content: Text('Deseja editar esta tarefa?'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: Text('Não'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                      Navigator.pop(modalContext);
                                      CustomQuickAlert.success(
                                        title: 'Sucesso',
                                        message: 'Tarefa editada com sucesso!',
                                      );
                                    },
                                    child: Text('Sim'),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        child: Text("Editar"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: Text('Minhas Tarefas'),
    ),
    body: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text('Bem-vindo as Minhas Tarefas'),
          ),

          SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: Text("Tarefas"),
          ),

          if (mostrarTarefas)
            ListTile(
              title: Text('Tarefa 1'),
              trailing: IconButton(
                icon: Icon(Icons.edit_outlined),
                onPressed: () => editarTarefa(context),
              ),
            ),

          if (mostrarTarefas2)
            ListTile(
              title: Text('Tarefa 2'),
              trailing: IconButton(
                icon: Icon(Icons.edit_outlined),
                onPressed: () => editarTarefa(context),
              ),
            ),

          if (mostrarTarefas3)
            ListTile(
              title: Text('Tarefa 3'),
              trailing: IconButton(
                icon: Icon(Icons.edit_outlined),
                onPressed: () => editarTarefa(context),
              ),
            ),

          if (mostrarTarefas4)
            ListTile(
              title: Text('Tarefa 4'),
              trailing: IconButton(
                icon: Icon(Icons.edit_outlined),
                onPressed: () => editarTarefa(context),
              ),
            ),

          if (mostrarTarefas5)
            ListTile(
              title: Text('Tarefa 5'),
              trailing: IconButton(
                icon: Icon(Icons.edit_outlined),
                onPressed: () => editarTarefa(context),
              ),
            ),
        ],
      ),
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: () => abrirTarefas(context),
      child: Icon(Icons.add),
    ),
  );
}
}