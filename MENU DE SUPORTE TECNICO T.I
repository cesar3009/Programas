import os
import subprocess

def menu():
    print("\nMENU DE SUPORTE TECNICO T.I - Desenvolvido por Cesar\n")
    print("1. Verificar e Reparar Disco (CHKDSK)")
    print("2. Reparar Arquivos de Sistema (SFC)")
    print("3. Limpar Arquivos Temporários e Cache DNS")
    print("4. Diagnóstico de Memória")
    print("5. Verificar Conexões de Rede (IPCONFIG)")
    print("6. Rastreamento de Rota (TRACERT)")
    print("7. Abrir Windows Update")
    print("8. Backup de Drivers (Lista)")
    print("9. Abrir Gerenciador de Tarefas")
    print("10. Informações do Sistema")
    print("11. Limpar Cache DNS")
    print("12. Verificar Serviços")
    print("13. Desfragmentar Disco")
    print("14. Gerenciar Usuários Locais")
    print("15. Verificar Integridade (DISM)")
    print("16. Ver Logs de Eventos")
    print("17. Testar Velocidade Básica (ping google.com)")
    print("18. Criar Ponto de Restauração")
    print("19. Executar Comando Personalizado")
    print("20. Atualizar Programas com Winget")
    print("21. Executar Manutenção Completa (Auto)")
    print("22. Abrir Ferramentas do Sistema")
    print("23. Sair")

def executar_opcao(opcao):
    match opcao:
        case "1":
            subprocess.run("chkdsk", shell=True)
        case "2":
            subprocess.run("sfc /scannow", shell=True)
        case "3":
            os.system("del /q/f/s %TEMP%\\*")
            subprocess.run("ipconfig /flushdns", shell=True)
        case "4":
            subprocess.run("mdsched", shell=True)
        case "5":
            subprocess.run("ipconfig /all", shell=True)
        case "6":
            subprocess.run("tracert google.com", shell=True)
        case "7":
            subprocess.run("control update", shell=True)
        case "8":
            subprocess.run("driverquery", shell=True)
        case "9":
            subprocess.run("taskmgr", shell=True)
        case "10":
            subprocess.run("systeminfo", shell=True)
        case "11":
            subprocess.run("ipconfig /flushdns", shell=True)
        case "12":
            subprocess.run("services.msc", shell=True)
        case "13":
            subprocess.run("dfrgui", shell=True)
        case "14":
            subprocess.run("lusrmgr.msc", shell=True)
        case "15":
            subprocess.run("DISM /Online /Cleanup-Image /ScanHealth", shell=True)
        case "16":
            subprocess.run("eventvwr", shell=True)
        case "17":
            subprocess.run("ping google.com", shell=True)
        case "18":
            subprocess.run("powershell.exe Checkpoint-Computer -Description 'Manual Restore Point' -RestorePointType 'MODIFY_SETTINGS'", shell=True)
        case "19":
            comando = input("Digite o comando personalizado: ")
            subprocess.run(comando, shell=True)
        case "20":
            subprocess.run("winget upgrade --all", shell=True)
        case "21":
            print("Executando manutenção completa...")
            subprocess.run("sfc /scannow", shell=True)
            subprocess.run("DISM /Online /Cleanup-Image /RestoreHealth", shell=True)
            subprocess.run("chkdsk", shell=True)
            subprocess.run("ipconfig /flushdns", shell=True)
        case "22":
            subprocess.run("control", shell=True)
        case "23":
            print("Saindo...")
            exit()
        case _:
            print("Opção inválida.")

while True:
    menu()
    opcao = input("\nDigite sua opção [1-23]: ")
    executar_opcao(opcao)
