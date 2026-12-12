Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44ACD606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 08:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHscZZM/
Received: by kanga.kvack.org (Postfix)
	id 6DBFD6B05B5; Sat, 12 Dec 2026 03:38:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B3956B05B6; Sat, 12 Dec 2026 03:38:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CC676B05B7; Sat, 12 Dec 2026 03:38:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 400A76B05B5
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:38:15 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C8F2980C51
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:38:14 +0000 (UTC)
X-FDA: 85534678908.01.21332F9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 33540100004
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:38:13 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="oHscZZM/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797064693;
	b=a3CnkodIVMDMeRVA+5ne2c64vGcPmDwyR0UFI/tSPedO+meeL101zKdSHMDJiLJURkj/9N
	Ojt1TIKwNfRnDn7xA3Y+gOTX1IQGBdJGMsiSQcnw9Y7EMx46NLpEmTNY5/Q4X8mXi9apf+
	TSWTyakhRbDa2pwTnP39z6dgzfsdiZY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797064693;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gCQtkix8skIbBDxWUtGsGKTgZ4SQRqxCt7v45i+AcmE=;
	b=0x2gWwGnUh28HmRUR+J/n5YZ+5p5PHjcUuCUreCzstXEzsbEltoYVI4KGGhUAmlKXuFWJn
	PH3K9zyT1L3/qQ5aw7g7I4x3nbWd+ODxvUrlpIwpCRNxi+dkGT/ybrEkCSTBBN+Xc2RkDp
	c1JnDB+5UlBuKa7tQ0ty5YA9NgzXQdE=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="oHscZZM/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 86A7A44337;
	Sat, 12 Dec 2026 08:38:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3745B1F00936;
	Sat, 12 Dec 2026 08:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797064692;
	bh=gCQtkix8skIbBDxWUtGsGKTgZ4SQRqxCt7v45i+AcmE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oHscZZM/rYgJK1LSl2Z59vQXZ7CCOeQg2gu5Htxw5iAXDYIEr2kabphR+UaQCYMpP
	 d2SP1GFsLV0j1OlOP99cjV5vaXrIXg/oIDHZvGtMO8mY0HjVfY7wDygp/wFv23aswL
	 AbfB6caZUjvfjL8Mq28LbE2jSb4llrrOFEEAe02bsYyUXKsVwTWUOtOrQSOMlO8Ekw
	 Snm3S7fb7Ke8RhZUkiREQsL9MCtGVS+RZpD6uLW5te8Byn2xsM2Eatt59FBuCplgeF
	 vJ5jNPDO1kMLDUOKdgrQiwf77zv9kZNv4DbxV1EEkplFCJB/EFCXyabQ/mh0Umimkg
	 bsUUN9Xmo6y+w==
Message-ID: <sashiko-outbox-265229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] selftests/damon/_damon_sysfs: support 32-bit
 systems for size range
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261212083126.596414-2-lienze@kylinos.cn>
References: <20261212083126.596414-1-lienze@kylinos.cn>
 <20261212083126.596414-2-lienze@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 08:38:11 +0000
X-Stat-Signature: ususobotbct3wpgh97pdusrgxuark1a7
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 33540100004
X-HE-Tag: 1797064693-293554
X-HE-Meta: U2FsdGVkX1+as4BxPfGwMeG2qXWIETRhB5CjV6Mws7izh2Olwr3XRO7iPP/vBh+AXXfNeWPoGOQI7E5UJwujGQEw6MO/JXeYKIUzdBQpcWvIpKDLZS7y1GR3Ip+WiAKsdy/Cmj1sBnonY4oSDUzEyQLdtwFA2M4MQIz45vFWD1KyWoZd9x5adxlTM2oV5QXbixUt9Fj23/xHoxcv2cG2FwTqj325CSKlMbXRZ9Gy20e3xZE3XowNZqBe7+lWjeeyYjuYlkpuqzv7+Z8o8xpZOrN7uTgGNvht3OkGGPAmvrcvFPUIf8RHiJAw2DJd5f/zFxbnyER8yZUBGeCdjDvH4Ipyl/XDidDc+QQJ9vsQSig04CeAbWxV57RC9TZS/8Pztksm+5DMr1VrE8dQK9XBJAxcN/pVLVrnurpF4xytwOjH16PpuldANJv/rRgCebffvIZtRQNU9+6sLFPRWRp9MczqXkl5tcArbbu8F3PLHoiKrHHZyg/IPUGI/0CewNlvSG7vigI8m4/P+wB0ib33hTHxHuWZar3H78hqCQTPc6vhfqBF3PvKUg/JXv01uxBGxHcf6bhNkBwoKTFSUdOmxqldd2b2vGKumTLWxbWkhMBPcIDZ9lDGE+9MdkO6gxM7g76pWXfY6HMjW/xAkLbrGSjBJAHjTGygGLfGbbUBTnvLHBYzZvT16Pd+M72UmLjdXJPmwDu+AyZDBfapwReYrmJKwANZE5ww6C3xEQ1DOZDAuwWaIgClEBqWcM4zx3Z20qVjJQWg3tJ4xQmzTx1tTmzCxDUVoN2rBjOvDS7rSPnx2gAzbCPzG/5mhDfRhJp47yxUQgmz60zyGmjuIXKS5pxSZsGILHEonZ6XRyLI23J88cOFWE4yPca48ZfkzyZ6JcAruj1+F5uuZzKL9b/1Xwirh9DvPqtJEaBgM3ydZTJPe8TjOg3VjwWzuJRv0gVttWBvS0vIexGo5LdwYGU
 O6uiQ6+k
 NvSRLjLQ6d+l9Ivs5GaUsTwZM7Uon8Hpt+VnU4H/JBseBjtDYVENqe8eEA28mWT/HVsgso/qQlocGHsx55zajXzEJ9P/snm4WhV4xu0tcAd0tS7Whuo7DCumvOyovoPM4wezuM+Ida/BdicdjRLDj1nM99u+KPipHZ3IwwbD/IiQF/LoONI/xJsanFbRPRdhtlU6vb4FDUH64bfBUjt9YM/jtfVXgEO7gDMRW+3Ou1EXnMS64AdSyV95Eowhr8knbwgVJ2LggUxUz7wZEa7MKdmlS0buH7QUmbdTBagSSJtGm1RwU4tmMqEClvr3wT5gf3JIlHLE1nCej6urx4XpEH6uRpsC+l1us3fQ6u8eajHiFplqbc6pgkL6dHGAoN0QRgXxwUzldsEfXnus29hmqOk29RmcQs9ZZlQO9IB8TeieOXzNWUxBDrG/8/DqE59p98YtkqFZenLGY9Qr3VK7etJCrWXwPIya6RBi9h8I30nQh69Sqov5LvpFrUD0ruj8zcgfU2V7RzBy7F9XKe84hMajU/+N9zLOW517YRTQpSTQy+PgkkXg9NgVYxzqNDRfRHy8pxrjpu+GGQ4Wslw1HA1QkMnN8fyvIJ7Wp6II8Sm7HW6JyIwxORQg66scss9FKeWl0tnn1DFcLKYesKmnTT3ns+StEPWszqN67UN5nWka2HgGl9fIkSfLSXRRWV2uDWTlM5QKg4lTxXQ+3QEs79kMCLl/8VxUn0m9DNHcmoP0H/2daxZ85neQrvILO+2QDUdtg0odWmC0CZsc0Zh8yhnTs64RHJ2eFu/a9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/damon: missing Fixes tag for 32-bit size range fix
--

commit 20c3fbba2e697e781a3e0f282d36b1af9db9c193
Author: Enze Li <lienze@kylinos.cn>

> selftests/damon/_damon_sysfs: support 32-bit systems for size range
>
> The default maximum size of the DAMOS access pattern is 2**64 - 1.
> DAMON sysfs stores the value in an unsigned long, so kstrtoul() rejects
> it with -ERANGE on 32-bit systems and a default Damos() cannot start a
> kdamond.
>
> Set the default to 2**native_bit_width - 1 instead.  This keeps the old
> behavior on 64-bit systems and lets the tests run on 32-bit systems.
>
> Signed-off-by: Enze Li <lienze@kylinos.cn>

[Severity: Low]
This fixes a bug where DamosAccessPattern.__init__() defaults self.size
to [0, 2**64 - 1] on 32-bit systems.  Should this include:

  Fixes: 306abb63a8ca ("selftests/damon: implement a python module for test=
-purpose DAMON sysfs controls")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212083126.5964=
14-1-lienze@kylinos.cn?part=3D1

