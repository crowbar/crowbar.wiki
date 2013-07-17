Mesa 1.6 build 3771.

1. Create a Swift ONLY cluster, no Nova.

1. Install all storage nodes via Swift proposal deployment

1. Test – Attributes pre Swift proposal Apply and try modifying after and re-applying proposal:

    1. Allow Public Containers = True

    1. Frontend - apache  (or native)

    1. Changing User & Group

1. Test - Swift multi-proxy load balance – new

1. Test – Swift Middleware – S3

1. Modify proposal and add another Swift storage node, verify all is happy

1. Test - Reinstall Button on a Storage node after loaded with Swift containers

1. Deactivate Swift proposal – Are all Swift roles removed from storage nodes

