import UIKit
import SpriteKit

class GameViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // 1. Creamos la vista (el contenedor del juego)
        if let view = self.view as! SKView? {
            
            // 2. CREAMOS LA ESCENA MANUALMENTE
            // Le damos el tamaño de la pantalla del iPhone
            let scene = GameScene(size: view.bounds.size)
            
            // 3. Ajustamos el modo de escala
            scene.scaleMode = .aspectFill
            
            // 4. Presentamos la escena
            view.presentScene(scene)
            
            // Opciones de depuración
            view.ignoresSiblingOrder = true
            view.showsFPS = true
            view.showsNodeCount = true
        }
    }

    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return .all
    }

    override var prefersStatusBarHidden: Bool {
        return true
    }
}
