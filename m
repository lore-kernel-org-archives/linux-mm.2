Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACB49606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 19:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdhhpW1k
Received: by kanga.kvack.org (Postfix)
	id 7A58A6B00EF; Tue, 29 Dec 2026 14:06:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 756EC6B05B0; Tue, 29 Dec 2026 14:06:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 66CF76B05B1; Tue, 29 Dec 2026 14:06:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 414CD6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 14:06:13 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A83511A0A29
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 19:06:12 +0000 (UTC)
X-FDA: 85597950984.22.AF7F34E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 0FA9CC0018
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 19:06:10 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hdhhpW1k;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798571171;
	b=VonOGBthr9sl0eMQ7W1uqxxCJ0REOh2TTV0xG0yASSjFnMhDYUnh/9FK+4O3ccTERnKHA4
	vHtomtSszpxmPgzuIqS7Y0ctFo7R+k3H97eDwC5Qsj+D2kP1N/GcuvCX18HUhUo+lAnT45
	BLMudzJtUMwl02m1FMA/rtenOhn9UAY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798571171;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=utGukAEFtDCenmj4GrI061jsRJ8r6Gr20mTgR8BNRgw=;
	b=XmDFapEVCIz/wkOB5PJ6azriAsJqkr7UDX5opYZT8NQvBoq0AnantmGT/FbUIXA4QkhJR8
	nR75+Y2gMKPqqW+zk1QDTlJm0s0alMKc3qd1TXOS0TQGIy2kkuYuipaQOlxMpZg13znTrS
	smGQd3m5YxGQkaKKdVmg2PMCheRASfw=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hdhhpW1k;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9427261132;
	Tue, 29 Dec 2026 19:06:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B94A1F000DA;
	Tue, 29 Dec 2026 19:06:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571170;
	bh=utGukAEFtDCenmj4GrI061jsRJ8r6Gr20mTgR8BNRgw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hdhhpW1kiuloFz7PZaXftgia2FOisY6Htn1ypfhX2HQ3ueu6zP3r1VCvtVd7xO+R4
	 S1zoP4ht7ieqd+ajOE+um34s21tep2PhiO3w8Ml2YqhXXfci6JLL4co0FsS++FPNZX
	 8pqqYCahWb85qq1iIHvid+eXHLDTvmbp1dSzRToMprOHEl+4mp+VjDpRgEaZmON/1O
	 6z2J5yGgvBhoEjdOSLpC/YRCZsTYc1/j7zBnr0712XX6TOK64vZ6TPLLUpzVmM6dx/
	 MlNapO1OkSZ9tnMArPWGhwdnf+BRRUg9sOfah7+ln8BiW7QAGLID9AhPMVz72a0awW
	 0e3ytLgM8Vf2w==
Message-ID: <sashiko-outbox-291967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Pasha Tatashin" <tatashin@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Alexander Graf" <graf@amazon.com>, "Baoquan He" <baoquan.he@linux.dev>, "Rob
 Herring" <robh@kernel.org>, "Saravana Kannan" <saravanak@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, x86@kernel.org, liveupdate@lists.linux.dev, linux-mm@kvack.org, devicetree@vger.kernel.org, kernel-team@meta.com, "Breno
 Leitao" <leitao@debian.org>, conor+dt@kernel.org
In-Reply-To: <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 19:06:09 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0FA9CC0018
X-Rspam-User:
X-Stat-Signature: 3798abazab11bwmbet5obeoi8us4ynbf
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798571170-962971
X-HE-Meta: U2FsdGVkX1/hVVLgWE7RkxyrkIPNNbES9Vco6AmPzD6k8Hum6/VYaj5YAfrRGtx+U3wYMi3inM5vkJbHT3BoCq7rtZWYdLXSxfXePxPyeqiHn7u190Sk6Ke8ZrvORPujQKOYdH6M+J+ttq2X3IPex62aCROm3UqrVRFK68iqu4J0UEbzJIl+yyeC6UvblbtJLLJCPRO7vPcZ9ifN9pLgCsfSpmIlGMb03H0j3VaJ63AVnLLQ/tIOMD4RpyMaUeJJMhRkuZ3sSk3cQEbb3VC3oEWK9cqXwQ2xZY9zRDwS0Tl3COoL26RQBEPKHtp60fPjGjsMo8E132vUVm3k0S5F3W30fjBuyoq4TJlLKhKXOayZ9/hgMsKJ5RaeILOc0oNcnNyKB8EoMzyCQ6WmH4Iavl4/b89/ThRy3rqYLn9aJ8jTCwid+Tv/ATr1uEsliTChChDgUGVvz+iklHY4e38KdNcJEpqG7AG2C2myt+vRJFM4ZAni6dh4Um1Ds9UjV50kri2V0FcD97jfeSVOoG6eSQFgvxPBNYzzQXpK1JusukL4gw0QJXe3xOPhV65MhXYRiFUYxVDP8g0qBAkD9pFsrxS3TDdXsBoFMDhUOTJikoWW3CC8mVactS/3G/nfk+nKR35gYy/8NKqb54oxP1OAxrN99Xt9l0/2v45gf6PzG3m8IIsx8q6pj3bo5jWBLB8wvdGsSAd2F0ysZVUDwm9yG0joaUp9PtVyxvdJJaZt2dEa9lDV55DAnqUzJewkw018rOi+PHvfV5Oiq0JS567hIFBdrpOQJ6LDDGSLZg+upVx4OwrzJ22nkYC2b6LrFNY9p+h74PRuAte5p7QtV/7xFmPZAqK5dqC6LLPowsPur+PRrMVtRq1kte0MaxPnfQJG/q65Jk/xYMfmfYLoPMJyyjq7z7vxrmBX4u7qEdZwgFGyHMu58Xe+Sl7WfOojDnFHcd/CeSlVaOuO6A+/kok
 VevleP6E
 4Jz5gRNBYd3UDYiiJ7w7Ieg79iboQeBXuVrMS9pWdsazDcK7+J+uXTc3oJUfTOnBBorz/DCbPc0IVfP7UzoO1fhIkbkmAZeTZQgdrlLkAZ67CFxGTrvXUvah7S1jQvW+vevGDMyFYQogasmacRcoudgBXgvrcPY6X16jXLOWzpcmMp38VD2UZ6ORxzhTRGHbYILrozFu9SUBEiSnK0ckpH5hLbOt4GIU371ECEKh4Yy2HVUtIIH352UNXxJXrdpPdJNH3rFagONSME3162tN5LHwSHt88C/D/T1w8p7lk/bGh4oH/JFC/tHUqjX9d9+sFfYifs1gqvMyvVrBt8ZHfRJSxYViPvIOf+LziAfcsmv7fXh8N1rStrHlKgEMMD9vjviOwchHck5ChKN3rVNWRqTeMOUt978kmtwglYWQzuFhyef5W2/GJrJqh9OcGAWIb7tVI/FRmMeHSMGppoC1BZ3eoqdw6+FY/u+2Kk+tA3NqVB28aG3BnRNfwV/wLuUspcGNhwHMDTbVtDc+c0rl5rxOIzKh2RszVRlJ9PVZfUqep5C+5aMGSiaz/259POoJIlnjRuh7CsuvKow3cR42dxBU7S9utwOjrJ9R6M7rsgUZYCvGugoVqQOzaJ9oWa16uACUP9+CLObZAEEG/DvcVC0cXP51xJp6pUhjs0u/xm2FAld6XOgB51I/ZMAxbR+/TA9IZ04XumvM/cMHgy7A08wxq84uyOdRkDLYhDhR1gJFklLKWrw/CHCNEMcHamFM2Vw98zJc2ZJS7VeGV19lBb6uErbxXdISwkE0YObXxiMEzhXhBNCD8r1dxsU4AamMsDIaffnrsA87CtPhwdClhO8YUztjwQjs7zXLe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] of/fdt: missed kho_set_incoming_failed() in
  early_init_dt_check_kho()
--

commit 432a9fe9103be54dc3320c5819beb5408b1df9b2
Author: Chris Down <chris@chrisdown.name>

kho: expose handover status in sysfs

This commit adds /sys/kernel/kho/incoming/state to report whether an
incoming KHO handover was absent, revived, or failed, and marks early
handover parsing failures in add_kho() and early_init_dt_check_kho().

> diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
> index ecc9231026224..7dadaf44833f1 100644
> --- a/drivers/of/fdt.c
> +++ b/drivers/of/fdt.c
> @@ -939,8 +939,10 @@ static void __init early_init_dt_check_kho(void)
>  		return;
> =20
>  	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
> -				      &bootmem_start, &bootmem_size))
> +				      &bootmem_start, &bootmem_size)) {
> +		kho_set_incoming_failed();
>  		return;
> +	}
> =20
>  	kho_populate(fdt_start, fdt_size, bootmem_start, bootmem_size);
>  }

[Severity: Low]
Can early_init_dt_check_kho() leave /sys/kernel/kho/incoming/state as "none"
instead of "failed" when a DT handover is malformed or incomplete?

Right above this hunk, early_init_dt_check_kho() returns without calling
kho_set_incoming_failed() if of_flat_dt_get_addr_size() fails for
"linux,kho-fdt".  Since of_flat_dt_get_addr_size() returns false for both an
absent property and a malformed one, a corrupted "linux,kho-fdt" is hidden.

The same happens when "linux,kho-bootmem" is present without "linux,kho-fdt=
".
Checking property presence with of_get_flat_dt_prop() for both properties
would distinguish a cold boot from a rejected handover.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798561164.gi=
t.chris@chrisdown.name?part=3D5

