//=================================================================================================
/*
    Copyright (C) 2015-2026 Sky kit authors. <http://omega.gg/Sky>

    Author: Benjamin Arnaud. <http://bunjee.me> <bunjee@omega.gg>

    This file is part of clientVBML.

    - GNU Lesser General Public License Usage:
    This file may be used under the terms of the GNU Lesser General Public License version 3 as
    published by the Free Software Foundation and appearing in the LICENSE.md file included in the
    packaging of this file. Please review the following information to ensure the GNU Lesser
    General Public License requirements will be met: https://www.gnu.org/licenses/lgpl.html.

    - Private License Usage:
    Sky kit licensees holding valid private licenses may use this file in accordance with the
    private license agreement provided with the Software or, alternatively, in accordance with the
    terms contained in written agreement between you and Sky kit authors. For further information
    contact us at contact@omega.gg.
*/
//=================================================================================================

// Sk includes
#ifdef QT_6
#include <WApplication>
#else
#include <WCoreApplication>
#endif

// Application includes
#include <ControllerCore.h>

//-------------------------------------------------------------------------------------------------
// Static variables

static const QString VERSION = "1.0.0-0";

//-------------------------------------------------------------------------------------------------
// Functions
//-------------------------------------------------------------------------------------------------

int main(int argc, char * argv[])
{
#ifdef QT_6
    // NOTE: The view of WLoaderWeb requires a gui application.
    QCoreApplication * application = WApplication::create(argc, argv, Sk::Multiple);
#else
    QCoreApplication * application = WCoreApplication::create(argc, argv);
#endif

    if (application == NULL) return 0;

    W_CREATE_CONTROLLER(ControllerCore);

    if (core->run(argc, argv))
    {
        int result = application->exec();

        delete application;

        return result;
    }
    else return 1;
}
