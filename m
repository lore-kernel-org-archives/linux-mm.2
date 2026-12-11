Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA37E606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 22:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=v7CXslH4
Received: by kanga.kvack.org (Postfix)
	id 6AEA36B00EF; Fri, 11 Dec 2026 17:09:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 684F56B05B1; Fri, 11 Dec 2026 17:09:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 59A2A6B05B2; Fri, 11 Dec 2026 17:09:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 363AC6B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:09:04 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BE1BB1C45BD
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 22:09:03 +0000 (UTC)
X-FDA: 85533093366.03.6C8323E
Received: from mail-200165.simplelogin.co (mail-200165.simplelogin.co [176.119.200.165])
	by imf23.hostedemail.com (Postfix) with ESMTP id D4C8014000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 22:09:01 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=8alias.com header.s=dkim header.b=v7CXslH4;
	spf=pass (imf23.hostedemail.com: domain of sl.lmysyibrha2timrsgyzdqnrmeazdmmbqguzdqxi.5kfl6rfro5h5c@8alias.com designates 176.119.200.165 as permitted sender) smtp.mailfrom=sl.lmysyibrha2timrsgyzdqnrmeazdmmbqguzdqxi.5kfl6rfro5h5c@8alias.com;
	dmarc=pass (policy=quarantine) header.from=8alias.com;
	arc=pass ("simplelogin.co:s=arc-20230626:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797026942;
	b=JWHdS/rSju/77ALohJjmqlTD0f+L98aiCdHhg4GgfmVKuV5496QcZZy1+9nPm0sVpSgHBf
	hJu60ymcKW0ILREaubMsxEBpJGjd/eevrBPUrXSOfsiPsKLzsjIGGlKZh7xD+Ekz0rzIGV
	pT8NTMm3EQZF4Kzk1tU+svST3PxBnM0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797026942;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0byPACD8eB8+OTpoZmggNx+ohsoZuY8Sa04I3qzWT1s=;
	b=V2qLQRz3W2YgAYO+1NxmIG2aAOwKWJXeUGr7LbCIOcUE3duu+Glhp8ge6aXiNmy42gkvYC
	DJ8NKSiHlQQQpr7ccpivuJ7sroHrBk3/bmDlDvBZgWqT+7zlbEa7A06qmROBU8OH/3wigU
	Tlys0NvP0mXAHRVHM71BV9503v3wl44=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=8alias.com header.s=dkim header.b=v7CXslH4;
	spf=pass (imf23.hostedemail.com: domain of sl.lmysyibrha2timrsgyzdqnrmeazdmmbqguzdqxi.5kfl6rfro5h5c@8alias.com designates 176.119.200.165 as permitted sender) smtp.mailfrom=sl.lmysyibrha2timrsgyzdqnrmeazdmmbqguzdqxi.5kfl6rfro5h5c@8alias.com;
	dmarc=pass (policy=quarantine) header.from=8alias.com;
	arc=pass ("simplelogin.co:s=arc-20230626:i=1")
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797026940;
	cv=none; b=cItcmBPRsjH4nSEs02rUKcbbSz9uWkbZUBXnk8r5IClTUI1t1Ymhll7lwug0Z7mS4EI/SOD3qQBMZJjacwTSM9vpjhGaBcl8IMc5G/XxtXZQqC3TpGRCkkk4or5ZSddYfLefoOKxZsnQ0bEFI8dVaq6nHJpbGstiSGOmxmiyi3FldSsBSWGhQPr+CnnuLz+9Jdkou9PZ5E9oZGOaxc5UG87oBc8Z825BREyPCvTUcgtCKcWpli3UZdYH0o+Mndut3IMmqaTqUoeAgqtbK9rmHnzcXNsvrEVLhJ78MwqnaKqDoI2ZIIRS67uUuwhqMSyWbbV2Ja3kS8tnyC8uJe2cIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797026940; c=relaxed/simple;
	bh=0byPACD8eB8+OTpoZmggNx+ohsoZuY8Sa04I3qzWT1s=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=yUqG3v8zxU85ORzwHrmzQhpt2yI2CRXieBUn5qjw4inS2zWSZF3sn+KHxo4EW2NBcKPLYnq0wj6tGdpyDjabkEF9Pkbguvk4YPkt6FeyhFUa0F0mc4vzF3Gx39fGpYVsLhcWmc9SK6NCMHQBE9VtTO8NTuTRpjHnD3W4iyzaPB4QqFZKFfAH1Jw3GuxMc84EOJtvsB4qKmq3w0V/G3BnZerzirtB57KZPQtJap2LAuPRJaHy3V9LPX1inpHvqDiD3P9gYZLZgCrug10c/gE0o3pIt0YfQzmrBlX564iiN5MAd/RHYwkB8BfwLbLx2jSgE1EbuIfVS5XLEMvq9RTFWA==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1797026940;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0byPACD8eB8+OTpoZmggNx+ohsoZuY8Sa04I3qzWT1s=;
	b=v7CXslH4nPs6BCv6LVyUSwVDqwzknsyzja8Fq8+WKky0X7PA9zL0RgcDtOcHK8d53CRFAO
	cLZFJch3N7r6iFjjPZ2G7NY8ttjeCdfHC//Enp7CJTFm1LE5AEUUPZ6n1BRLo/DhDO8LtA
	yE30Ahd74ka5SZPv/1YAb5WB8TzU3wg=
Date: Fri, 11 Dec 2026 22:08:48 +0000
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
In-Reply-To: <6b20fa0d-997d-44c9-925c-dfcc1e1e0188@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: =?utf-8?q?Radek_Marci=C5=88a?= <github.unusual340@8alias.com>
To: Dave Hansen <dave.hansen@intel.com>,Sasha Levin
 <sashal@kernel.org>,stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,Ingo Molnar <mingo@redhat.com>,Borislav
 Petkov <bp@alien8.de>,Dave Hansen
 <dave.hansen@linux.intel.com>,x86@kernel.org,Andrew Morton
 <akpm@linux-foundation.org>,"David Hildenbrand (Red Hat)"
 <david@kernel.org>,linux-mm@kvack.org,Arnd Bergmann <arnd@arndb.de>,Michael
 Kelley <mhkelley58@gmail.com>,linux-kernel@vger.kernel.org
Message-ID: <179702693895.7.17627505963965946384.1854226271@8alias.com>
References: <179693390501.7.3488757405834672446.1850839084@8alias.com>
 <2026-12-11-1-daily-reply-0022@kernel.org>
 <b264c510-1bdb-4b1c-a5e3-43b6b30a4d19@intel.com>
 <179701735704.6.3040549551865701971.1853860078@8alias.com>
 <a32fffb6-795b-40b2-a819-0da4f70281df@intel.com>
 <179701966063.7.4608772741601792994.1853951449@8alias.com>
 <6b20fa0d-997d-44c9-925c-dfcc1e1e0188@intel.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1854226286
X-SimpleLogin-Want-Signing: yes
X-Stat-Signature: uuqmeqxp837g1d8fdu3s4m118w1i8dqx
X-Rspam-User:
X-Rspamd-Queue-Id: D4C8014000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797026941-832238
X-HE-Meta: U2FsdGVkX1/TN6+n85MlwB3Q8GyN9Fb/AJJ/C3mmu0tVOe9L1qL1FRHWc8E7Bc+JtEtZ1zghA+B/J/gYFdtV4eYlwDu+7D4FjhlRD78uOZCHyK5xN2Di/vsKcYzZvhriDWx6D9mHuiE5w4UFHdOZLnmm5enwYU/+ISSgfpVyTP5qYoJ1gWCiNLcuiKd/wqt4Wqo95r3m8+S4Cx9KwNghsKhz64oB25ZhFHxhZLg0TIZOOwaoIvt3USlIUy8neXpOOxqeHdUdnRUAsCmrkwFePILoFI/7xk9+CpFJBnNMPqKVcFJ3Y5VvPcR3R9XsR49sIFGM0Xqw8WbCFL8YrPoh5SIW7VDWgJglO+81SAQ2MOwHSUEoTG/jfqomPDoFlmkc4d4TmaHQwTN/NE93J8yFM0Tnq6fOUMTPZS1MeVNtoCHlbv9HHK+oZS34i7C9qTuMHKrukmi28JYWQgmoTZO8wpd5X8er0KbYrqeaOiW4kWK5O2NOn+KqOb0xLrFQO92HeK1DwQBQy9VfOJ/2UjS8eL0f/brWRJ9cqAS6MtR1iUYskZpY5QHnmVGBdyLjA0SSZpALWyzO3f2o9G1yUtqRFi/7janLoSMdoOeV/JZxuSFR+g+//XGvEdVIKB5mDFjM6AJDt4CshZyxJHVVqetzn7RWXJfvCwlnI8072MhN9mfQs2TZ8Diz6fDDLg/ni4z0eE4yccFppAWOK72odtVB0tfTCl3tuptFROF3qPiuHHo4cbxfjmE2w74Aj+G6+HGxXfub7VtYH5pqpK3jMAFqg4uKomgFUk9Rjly8gsyMuCBTgNhwlJcEAz5Cc7/aol8nS44c4o4kZP7b2hbjRnC3YGR5YHgANhSLPjGa6IFNHTc6Z/+gXCsgSTvI0K8SlSnUAPyrV9SAUwQF3FxUk37WPYxm5oVGnpO/AkIgDBnpFzVhNgIbYwc/IDl3gPdF4Gz3Wp9w9nZ89OS1fyIOx0G
 ZasaQc1c
 g16HOewKmjprFtUMJw0vag1k8825y0iiB0setVpsr5pE40PRC4p47/RfB4wJ1lwT2+v7r9cN3erE31GsHVzT+9H87znKKcYktO3dZ+BVT91IWltDucrh+lGnnTyhepmdlt/us5+odz49FHdi4Ln9ZkrqsHhANdkVTSaCBEGZfhawXovVabuYxWj3SzkIQhQSEEKOXZVPCEnsXhRvAhk4nPdymVOwZgCbcw+XIUPSw/QSbp/rVmVBMAhHzCNmtDZLga/9n+UGgVXYFcAlvJECz81dCLbFjgEJMIuaBb2Q6kKXN+fK113zXE/TcNDffDXEbou2FSIs2dYTnL8TFLBv6Sj7w4MCx0HEfbPvriOFKrsaZq93Ry4apt1puNbsFrhqiOIBCBSDNyhjYZ/V99jRuX1w1kNZoH92OrIcK81Og8clK7McmwrTq2RwMd5HfeVvx0XoX+NdJTHzo0g4rMWgi9hxzUcxFTs32K+NMaGUtsA3wFe1vtdwPI8l5KIGYFJ/baZInft3FPFo+oLNJkYQTqkiCpQUqW8gI5Uaq1/BquFdpowzZmEYW/MBWd5zwppi7nYJIjQVdIKLv30+ed+DeinbElHRttw5KvmWoHhTkCYmFZ2yMNwuKDLwmLhtXx+1lDciBscoIF+yEYxKbUwTXu/3EdSmV4Et+756yjmkF4ihbBc3jRWY/wWObzIsaLZ66+VxYSam6hMMqOqBSxrisvs1t9rp9b+ZLtVBdgBicfmo/KbeJ4oET7TQ+Xdix0ZwECzbv4UL5PrLlBIKWBGF23KwgoUz15B3tWEVl5J502iDSMtJcIsJkI7ZwIA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> There's _something_ else in that setup causing this whole mess. I
> have run 32-bit kernels under qemu with >=3D4GB of RAM all the time
> without issues.

Incus adds a bunch of virtio devices like virtio_net and virtio_scsi,
which got mapped above the 4GB range causing them to fail, and the disk
device not being present on the first boot after install.

By the way, the installer worked fine since it boots the non-PAE kernel
(but installs the PAE one).

> We can nitpick what they mean, but "i386 (32bit) is no longer
> supported as a regular architecture" is a bit telling:
>=20
> =C2=A0https://www.debian.org/ports/i386/index.en.html

I meant Debian 12 which is still supported until 2028, "The LTS is
limited to i386, amd64, ..."

https://www.debian.org/releases/bookworm/

But yes, Debian 13 dropped that from the official list.

> There should be nothing stopping you from running 32-bit userspace on
> a 64-bit kernel, btw.

Right, I probably could have used a container instead of a VM, or just
used less memory, there's probably a lot of workarounds.

But the bug was pretty mysterious and hard to debug, and I traced it to
this address cast, so I thought I would submit a patch in case anyone
else hits it (even if rare).



