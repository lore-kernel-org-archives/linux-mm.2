Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 649D6606A688
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fi7Sr+vS
Received: by kanga.kvack.org (Postfix)
	id DDE556B00EF; Wed, 16 Dec 2026 16:56:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D67FF6B05B1; Wed, 16 Dec 2026 16:56:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2F7D6B05B2; Wed, 16 Dec 2026 16:56:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9F7316B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:56:54 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 369A2A5327
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:56:54 +0000 (UTC)
X-FDA: 85551206748.22.8A1AAB5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 8EE6840007
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:56:52 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fi7Sr+vS;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797458212;
	b=fw8QGerj40BOr5IvSKtWiBTPFmyK59NyISO//1D5E2AHtf7+XjocV8J+i7fqsKF5mceMIG
	g0dvisvoc7YAELHsACee/2KH/ZoHv8Z55yfFY04mk6MA4nSJGsPYi6uurwIa1iCe3XXPX2
	Tx4jkqjnjz8+gW55PbuRKTskK/iZ494=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797458212;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7oMMfEzAuuj4hZKtdK9w4wwtHqJJWHkCXLSBpCo5YUc=;
	b=AGt7KK/QiS4G99Qzb8WyKxWUy2EovyzwdEq2yUtC6olZA53ddcK34CakyHwPusxdUA4HC9
	vUgG5mF2qjWvneKi3ZUDKbjCBZOAj+IPWmf+nnhRmXOyT+T1fvf5as2xYudn0mjkFwQCI1
	2xLdRExsuQcAVU9mrVNC1+vk1CwkyO8=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fi7Sr+vS;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0087745D78;
	Wed, 16 Dec 2026 21:56:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D7A51F00936;
	Wed, 16 Dec 2026 21:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458210;
	bh=7oMMfEzAuuj4hZKtdK9w4wwtHqJJWHkCXLSBpCo5YUc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fi7Sr+vSgumxzaTuxsXU5BwJ+3b6MGujhdq4t7dx6nL+dVw5ETnkXM+I1zmHpf+XX
	 1h9/Ix0uFFJwaofCeiHPjzZIOxA+lr8UvkLAzz4uqQNahzBGAgG3N8/130Yc1HHV+g
	 4aD4B2g0EoqnHhamMTySTs52RSaMeE6jUUnNwIZXA2kD5Kt2OBbhkm8Azdt5N8qZbl
	 csm1mc7CC/Jb0BLQJkSav2zISa3WgYzAQwry8wz/CMwqRqnEghQCKKK6+aP2+XUyzv
	 uFPExvjHtuvh9WY23g/nubkBSFfYQE8g95BZnH/gYnF6pt00fR+xG7uPC2KvTJ0yKx
	 4UJN2Dh8QXD4Q==
Message-ID: <sashiko-outbox-274046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/20] PCI: Add accessors for the saved configuration
 space header
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Matlack" <dmatlack@google.com>, amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org, linux-pci@vger.kernel.org, linux-scsi@vger.kernel.org
Cc: "Alexander Graf" <graf@amazon.com>, "Alex Deucher" <alexander.deucher@amd.com>, "Alex
 Williamson" <alex@shazbot.org>, "Bjorn Helgaas" <bhelgaas@google.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "David
 Airlie" <airlied@gmail.com>, "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, "Jason
 Gunthorpe" <jgg@nvidia.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josh
 Hilke" <jrhilke@google.com>, "Kenneth Feng" <kenneth.feng@amd.com>, "Lukas
 Wunner" <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, =?utf-8?b?T2xpdmVyIE8nSGFsbG9yYW4=?= <oohall@gmail.com>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pasha Tatashin" <tatashin@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Samiullah
 Khawaja" <skhawaja@google.com>, "Shuah Khan" <skhan@linuxfoundation.org>, "Simona
 Vetter" <simona@ffwll.ch>, "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Vipin
 Sharma" <vipinsh@google.com>
In-Reply-To: <20261215215406.985352-3-dmatlack@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-3-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 21:56:49 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8EE6840007
X-Rspam-User:
X-Stat-Signature: ynd6kfhgyxmyokjts7wpfdq8e4s4pkww
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797458212-640573
X-HE-Meta: U2FsdGVkX19afQGl/UdpJOcGGQ0y14XDzGlmKMQ36cIM5VrMvEbLsWGwzt+jL6tugd9maUvP/Lw08zrxCsV1vfTW9+6hQL2xgUcR1Yq26oPCLJoLVHvB0ZBBva1R8Oo+RmuZH2YxBTEXnIHW8aRoH8Ahxlb21G9+K8zclddmkEywcOjO46PrAikZYCFvKGsXF1M6YrNHEHMZJHwsF/qeoD5qwfZFWHqwEP+h4Qin4dfxZV3NuPxLLVuMu9Sc8bxypX89RG+UU+8HaVyINdqLadBJWeess+iMpGlq8ndtLDSpAVv8XSAmXz1seW8NkvHwZMXM1c2H1XtKxINlMuVRI1JdtiVl9iJvvZd41Vzlw5mq2vh7O2UkvkIp4axhWk1I4NMACWjN68Lw/DG081wqG9i1HYbVSeBCw658/npknjBWTHJP/pG7JJPsnPeYXjizKEJMRm0koZeI6fs3oSrR5ZO3TMlsfepn7CBaPZ+aM4Au85pYvKKFBo94+kD0z2M6VHMG0htSAvw6Ab63hthalVSuOE1swGXp/UJtc+8hJ79i2NK9gHoyVg7fKIveGhrLoYashPq2KjEKsEbr5ggbhjg/sQmBMHUdlxiQq1a3Ate+b4Bwp+NIdQ6CpFAd06JcLDlcebCJ5EMzL7dZ9HsROAJ57L/XR+uRztyaDfC7NnnjB+25I74fVaSidMq33mZ2R5BIW1K+Cp18KCXEIKfB0NHn9QDhyw6HMsEYagFH1Lc0rgbwnD3DZRSj0562wmDTTboj+/rroi/puPPTLW1BI4Ra3Jal0IF9faFyYZLZcK3+WN6BWykR9BU+J3uTxdZoj5U/CGWEuTYoWwPEh1xZa5gmDl6wKdchPxn5if/WNS12mMoSY1/36T1CL608p3609vlRsQyDarfQiz2Vx0MRGkkeO3pR+nri2LOLwk865ifDnptsFKdR+ppvmFhzl+eH3YCRMOknGOj+7aw3Zxo
 b+SchKCy
 CLP4/iwOd5CIt4aJDoL5+RjxOwkqJhMXOHYDwS+ioMvmbx8zzt4c20AXicDSFAx/0i1SHDLtgjIY5n/VLQfPtGiczD93WiRNZpHxfnWwZMCG8NXpDIMy2RD6y4ozcBS4u3HYEl/0YW3X98ufxHhvEjXrTAi86nPssirnGWhnFuEIRBO2/9Op7rn9k9vED8/f5KEjhqj9/3Zs71XuP4S1Z54ZxJAQwT3yHuv0RQZnPgOrfDd2HRQLvc1J9/fjvtvJJHNGilSM4VibB4DlUyzEaPH3U9dYxHftGCsAHjas/AsrUJDYRVy1iZpVYpmx6Hds1/x+U7gfP8bWGQk9kJp7Ic7wLxTYF7+uIz958WueQ1H13aU6/x4/dtG8eIiDqjU73DaticiRvBV8Wzgo9+AXG+07X6G6PZVX7nw8Mlp2iIvDVKX13UdvgFIK+B3k9fMZLmpKlDNGkFRI2tJKnfrTaAOdEB+9/NIJDFJ9buWRpD/KvIlcugq1h2pC0y8f/exFuSi6jyRw6w/AkSHCD83IFl8J7Ult/dFrOGsUy/poZlro9uLAURF+479AtDWKeLqKXt8IXrBoPoraTlyEp0f6Bt6p3/yJFZEDjyTbTG6Y599CAh/Qr2/KkWeUr/8UI49rst0dPgvb7Y48jj1XrqgmmSgTE7iwTvujq+if1mEE/WjDBfmoKpvGAwrE3NKTipdqZkd9S1FcJQVqQE8XNAogKx/hzEwOilyzUkNbTQEHXAfFZ0IhK34FALR3kw5Zid//dUsIPE1lgk/ckOpoALh3Tz2FL+w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pci: missing linux/export.h include in saved-config.c for
  EXPORT_SYMBOL_GPL()
--

commit 06f631f52428fc77f9a56f43748b3b9b39974494
Author: David Matlack <dmatlack@google.com>

PCI: Add accessors for the saved configuration space header

This commit adds pci_saved_config_get_dword() and pci_saved_config_set_dwor=
d()
in drivers/pci/saved-config.c and converts pci_std_update_resource() to use
the setter instead of indexing saved_config_space[] directly.

> diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
> new file mode 100644
> index 0000000000000..8c0addc496c4f
> --- /dev/null
> +++ b/drivers/pci/saved-config.c
> @@ -0,0 +1,56 @@
> +// SPDX-License-Identifier: GPL-2.0

[ ... ]

> +#include <linux/pci.h>
> +
> +#include "pci.h"

[ ... ]

> +EXPORT_SYMBOL_GPL(pci_saved_config_get_dword);

[Severity: Low]
Should this file include <linux/export.h> for EXPORT_SYMBOL_GPL()?
W=3D2 builds run scripts/misc-check, which warns when a file uses
EXPORT_SYMBOL*() without a direct #include <linux/export.h>.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215215406.9853=
52-1-dmatlack@google.com?part=3D2

