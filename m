Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F352D606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 10:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQR8rKsH
Received: by kanga.kvack.org (Postfix)
	id 07C846B00EF; Sat,  5 Dec 2026 05:54:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 02DB66B05B1; Sat,  5 Dec 2026 05:54:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E85D26B05B2; Sat,  5 Dec 2026 05:54:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BC5036B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:54:11 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 942BC1C3DED
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:54:09 +0000 (UTC)
X-FDA: 85509619818.13.B457CC5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id EE05D4000B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:54:07 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TQR8rKsH;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796468048;
	b=QhkpkxIXuhNypui0bTE2Hb3kQozbSD+/OlipKhRFZ99oVY5Wz5c3CogZkckEtcZRZoMoOh
	PJb4mL17Df29tD+DmLfbOd9PcUoKe0KU/cORnax74Qe8G+S8NtDg9q7zTAo4otbGd0sFUh
	aj8hbugsitO7ETFujF0EOJyNruQH8Z8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796468048;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9mrUzeu9MjuiAibthEcfTY1RF7gCYsjw86IDbwivFzs=;
	b=s0dQ+nuYT1LZwy34xPfdorKTFQn+cV+mXaBgnxbm6i9408x9thFYAghxfem0c+bzWkG/MS
	Ua5E9rg21gYynNqjWpYTsTzzDu03tyrabK6OEbzf83XVMBlL6AKu9e6zMaKstKQcrzRArj
	/Gw0J/M/8xo7TKzv3AOJ6uK6LIGTWVE=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TQR8rKsH;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DBF2C417B0;
	Sat,  5 Dec 2026 10:54:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA4351F00936;
	Sat,  5 Dec 2026 10:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796468046;
	bh=9mrUzeu9MjuiAibthEcfTY1RF7gCYsjw86IDbwivFzs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TQR8rKsHtdi+3MuxLZML2deltiRvCkC4UiAdydPNeJ2FCCH4Ei2V0vojj66cA7Y/j
	 JPqL+uqhg+T63uhYF4ZInlXk+UQ9D8hTVUdF5rS81byc+tjDci0dcbxLzBWz5qPdzQ
	 60U3z7XCdzxCGSOb3s/ZoN9BFu0/z5okwHnAn0tBrdjBajJpQ7UvyRhR/Gt7CRHMRt
	 Thb+GhQ3tGxQfXSjzLrH3/HsjEzsIgazrQ/zVsQlyOgGnDNOOAdLW1i2W5eWxLz496
	 7zIId5zMou8RhuyO+GJS+LhgvtbQg8kt+XN7NZT7lxBs44VDDFhaYI8RXMaAxqiKPb
	 QDa+800uJEJSw==
Message-ID: <sashiko-outbox-251420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] Documentation: kernel-parameters: memmap= and mem=
 in confidential guests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pankaj Gupta" <pankaj.gupta@amd.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, rdunlap@infradead.org
Cc: "Arnd Bergmann" <arnd@arndb.de>, "Dapeng Mi" <dapeng1.mi@linux.intel.com>, "Marco
 Elver" <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>, "Tom Lendacky" <thomas.lendacky@amd.com>, "Ard
 Biesheuvel" <ardb@kernel.org>, "Kiryl Shutsemau" <kas@kernel.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, "Mike Rapoport" <rppt@kernel.org>, linux-mm@kvack.org, linux-efi@vger.kernel.org, Pankaj.gupta.linux@gmail.com, "Ethan
 Nelson-Moore" <enelsonmoore@gmail.com>, "Karl Mehltretter" <kmehltretter@gmail.com>, "Dave
 Hansen" <dave.hansen@intel.com>
In-Reply-To: <20261204105341.252273-1-pankaj.gupta@amd.com>
References: <20261204105341.252273-1-pankaj.gupta@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 10:54:05 +0000
X-Stat-Signature: apernko6qdfchd5c57rzjujbmwruy6pp
X-Rspam-User:
X-Rspamd-Queue-Id: EE05D4000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796468047-224530
X-HE-Meta: U2FsdGVkX19U0DH6kjc+xPUTwgZ4tDwhgf17PZHK9jYEQAWPgr6MXEHdklrX1kluYl/gTimMbHPkdf49Ng3Q5cSDVOX/UTNrY9hrL68NhzmepV/yamZDpH/74cikJJxBOebXx/5XgK7A+D8N9zpKEdjruCuk0KDToojHUufhzqvdDhDW1d7UyjKpotsZuKPwahWlY3/oY5q64HDejWzbe7BbYVNxMeFiiW08ZTuOVtRShYmyzanEHlyN5fBs0yQvtGtWg32kzcFZXH0LcQ9q8UOMx3DofAaEvcIO+JjsXREPCCOsL18cDiTssKkbDa5+WI92f99IyJsDI2D0TafjpOwt/XM3rFjKiF1CWrJg/sxeW/HvSOBUqVa+h90elP+ePENdOYZjawlYgkDLvdPSEy9csh8UQ2oC3ESjuLCJuggsqKlEXBtJ3GzZTVXMyu5sKQLzrNW1/M35613Gt8oy33dnxA7JVcTpvKgn6LHjUc69OuKby9AHcH+7pneKiaE9XX6/eiLNuZ7uttcpClYsTihBsSWLxq/zMC2WiqDlCE6oWEUW3YcqluIBnvZM9rLnrPKit7PZvVqWMHd2Tk+AnX1PGwL2GaklJ9N3iUoaa48N/dtwJ6WG/OkTXLXa7eVe8a7Kojw9zMVUQj4HJu3nNhJZhp2w1FqxEfJf5a9HcKHdW7x2K74KjlkYBi0Fe1MF07aDValBE+82EqpGjIv4wG6YEC0yYQfRU035q6JvhVEgFB7F9cm/ceBv8quKHCMJIHx8Xe3QBNsu/Fx5D9YA6czTSRz8JzIpG1vk+c9LguwYws0cKMCZUEkAfXLLuQtOh8cabOnmDoMt4A/TRp5jx67XNOpsNwkjRcagcK/AYjF5mB5frxZIIm0pSpci8yeLxHqUHDV/+R8FO11hSxvOBjkxfxumTp+gJB29WjXWy25Kby+gZ8DVJ1SwAcpeiEuFr3WirNjBlVCOLiJIoMb
 547YVnVz
 KlPyzZ8oKJiNCyfwUGBDIi7fjCmSeZknDH+TJvVAksUH32ZOwegdmtPFjVrAgOS3lt2/oVTpRBGRFBeZ/JHf+PcfCtehfzuNKSG/gncgqGXu2v0/YXvC+LPk+0zVG2dUrOpApr8KKvERugbkLliw810CEe3opjGrI/K8fHgtUVDVjBGDIVOB/nv3Srxf7nxbpWANqHb6u2Asl9d985FaunpOJf6C6NYOJw+yxwCFjM9ELRDIibW8cAIHcgNbuslrdg9HMFSu021Gf9aoSah4dStfGx97582pL41VsVIhcfgUptnWoape3b0EcxLJX0dA9wpL86yKzb7YL7sVHA4uEwTzSnXOoVBSMe+DC1qoRLOTWvSQXy3594NiK/SnYQ4Lw7kZVeEUkEIymGk9p1OtXhN8Cz76so6ZjlMf79F40u0WhD0wZEa35QF1SSLzAqFHLRzmGa39kKXDhUUcOrh1XR2JLHTGph+A35udlGneCZm2mqeLA5YR7OXuyYLwfixbPauzR+4lltdsEf6msIDXjN3RUI3d6fLXeEDI0vPR7PqybNxDyFVZyPuNf0q/BWbzCnXLXNseXL5jZJoPby99cO4F7AsjITtCGuS4ADy6z4j3VuPuIS4AJOgOSAlY9q5O+jfuiUZa5PxV0gw7LKLTHkDvXsMlHyTG50YyoPQzWz82gXaJx/58pC6nhTs2beK5YPLfENpnwudzUE5JFHAm1Vg9lsJY6o01XXIirVhFgPeeunhwNSWJguaL8XpluT80ypVhUaRiUPbmcA2o2Pld0+QVgiEzv3opM/FSah0WZ95Woqoi/G8CLUHyBBXKmRXvDSijOHA/F4Ik9O4Mz4oNsJcjY/Skjb5Qo0IE5a4eRfVCeCTe2A/E9ZpZ2DQm1dI6V/IQ4BXXpaLJ5zAt+ODGClpV9n5dePziBLaTHqafmsJY2k4fzIsLHYN/KnQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] Documentation: commit subject mentions confidential guests
  absent from diff
--

commit c9b04631d07b7053a68487570241454cb5647352
Author: Pankaj Gupta <pankaj.gupta@amd.com>

Documentation: kernel-parameters: memmap=3D and mem=3D in confidential gues=
ts

This commit adds warnings to the mem=3D and memmap=3D entries in
Documentation/admin-guide/kernel-parameters.txt stating that these options
can and will break things.

Link: https://lore.kernel.org/all/96be8f5a-8f65-48ff-8263-1d5d5f706354@inte=
l.com/

> Documentation: kernel-parameters: memmap=3D and mem=3D in confidential gu=
ests

[Severity: Low]
Should the subject line be updated to match the generalized warnings in
the diff?

The added notes under mem=3D and memmap=3D apply broadly across architectur=
es
and no longer mention confidential guests.  Updating the subject while
keeping the confidential-guest background in the commit body would keep
the shortlog accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204105341.2522=
73-1-pankaj.gupta@amd.com?part=3D1

