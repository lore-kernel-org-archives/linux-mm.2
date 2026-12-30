Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 453C8606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 15:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wyxber+k
Received: by kanga.kvack.org (Postfix)
	id 29BB06B05B0; Wed, 30 Dec 2026 10:05:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 24D156B05B1; Wed, 30 Dec 2026 10:05:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 13D556B05B2; Wed, 30 Dec 2026 10:05:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 992916B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:05:37 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EA7CF140BB3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:05:36 +0000 (UTC)
X-FDA: 85600973472.24.1B0B0C0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 28197140029
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:05:34 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wyxber+k;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798643135;
	b=On2tWeoe162cBs7kdlSHXuWMvTcY/xPv5kfOhfXj6NqJ6fwCcZT3cS+fkOYcrQ9g19qiMf
	ANu09R4t2ypGMWvdonCKHppaOArRpLKPRWBNlDsaQeY0ui+ftTuV/Kh28EWlsFSL+FQtAt
	SvxUOmC3oo3TFiSbJmAXfnSdfgRFhNI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798643135;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t180oPWXgqALC3JceXpRwxH/tu97U/DX0k3LhmeORW8=;
	b=hVY1KpATi/1oYLLZrDLaMNdOwM1tXjgFT/FI0P91ItnTGmQZEc0tOn0nGXepPGW2UbPR1U
	QtJfYGFxu9fEyYrRqPUFqxscWycNBSZX+YKQgU7whY3CKEWzfor/i/tTaeg/bQZYjsbmvI
	z6c/o4qEUDmlMErKdbz/KvIa3RwleBU=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wyxber+k;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88D426011C;
	Wed, 30 Dec 2026 15:05:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78821F000DA;
	Wed, 30 Dec 2026 15:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643134;
	bh=t180oPWXgqALC3JceXpRwxH/tu97U/DX0k3LhmeORW8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wyxber+kO4hSaB0rDAezQf5ijXraKpbXaK632qAw98FBDlYjv9i/nyTlsUQKtQKff
	 7gZYAIaRQTQiAZ6XCL5/KMEeB9ZsqVOgQEtEmcDS3pvQ4QnPF9SrI5CLX61ZiLEPYp
	 VPUFgBOV1DDiL0E+5ehsKdItBADes/aEoRpo8vMeiB2e5yvYp4/hwq1Z7HmrKhSls8
	 O8t6HxRQDVX44jp2s/bKXP73plwE9kgEuw0zwcYiwpn5U2agRtfo/VcamOE4/Yy5Qj
	 LkcS9MiI0umHg4lOw0fqmIcLYJECKI+hndnLLJCh+GAibxXJTlz6hOaqI0A+ApuzBw
	 NgGUPacqJbwRA==
Message-ID: <sashiko-outbox-292966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] kho: bump the compatible string for the bootmem
 rename
Reply-To: sashiko-reviews@lists.linux.dev
To: "Seke Kazuru" <kazuruuni@gmail.com>, "Mike Rapoport" <rppt@kernel.org>, "Pasha
 Tatashin" <tatashin@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Rob Herring" <robh@kernel.org>, "Saravana Kannan" <saravanak@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, liveupdate@lists.linux.dev, devicetree@vger.kernel.org, linux-mm@kvack.org, "Chen
 Pei" <cp0613@linux.alibaba.com>, conor+dt@kernel.org
In-Reply-To: <20261229150506.1644-2-kazuruuni@gmail.com>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
 <20261229150506.1644-2-kazuruuni@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 15:05:33 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 6cnsukmzzu96wtq715awznnuh8j5bxhw
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 28197140029
X-HE-Tag: 1798643134-384427
X-HE-Meta: U2FsdGVkX1//Y0oTOuuAXu7CQMRdtn+ZjT6Nqjwxqk66oTzhgYmddM2oxCUUBn+UKtROBLMRv3x+XAYIQwxlE2sbmg0zXnl1zZg46W1rxvmccaX1Ae9A0UMaDrU+Bu6l6XxeLKDYEEyqjWRS7HSRPDk9w2XqvfUybDzMbqKZpzVYKAtvNGjq/DOSXPmcYaYRNaof4dCbbp4o/P5qqVaCza0/4ZgM+scWkjSmNwd57xyGYGvAnVu+/DRXQiBLbzwrmilULd20uo1/arRaM1fGNjL1RhkbOQafdShlHQ69fJQyrkCdBkjlxa/RjyNw/Chy15+KDwEXM+kiTNpM7sfFuPYBXofzF/QC10G5EHpbP1qg8CDqKewDmrQ0jgQt7UeBhE13aD9fOVk+l8o2pavTt7Ma+j2zsy31HKQ6XBYUumyYnZMZSwf5JwG7bN2jcBOsyOOrxm1btnI2PVxjNmjJJ+OrWibG7ppkWNBubu8BoIc3n11NaeC9ePoHGBpWgwYuvQVRdRhDxTfM8vCEWUKJDh6tWkRmNbQeG36AS5y8ahjVwqM3vZLsM54wEd/S7GRWpIggxUjGt87pz07O/pk0G7oUU+k2SanflavuhBUfkpvWfzi7B3oVSs5Cm4ac4Lu2EaNIEkptSvzeFaxWV0zRFjTn6M7D9F5HgR/ZiLxbD0hTYrrjy/cx4qq9Fr+oxRZWWAk6zVSRw4jESpf8t4dh4JpotNtw8DVeWo/mgY4njfOGIWNSA6FiSGZ33Y20OHUxVvuIdOecV2URBLfBzCJGrysmrbbSKdpxd73RN9dtC4xC2A07SlTaC1oPSsCQpxwj8aVf3Af2yQiNsySUAbAKoJrkF+WwJGvN5QYGKTFXGZJhOezZXjBg+jggKmKFqfVAOnHOAtQXS5IKTXVRzW6jyLpgtFPdFY6ugs3gp5Dkcax0i+4E4EQjxQV62BETYumh25y64aDDgjnkubymi6L
 +Kldc83f
 u+S+EEtF1/XjKH9JKFYl6VvPXgub7rdxPM//GiF8wkaAIwIlJq60x7oU8UI0z+zQod3RrX1AVENb/5LTYQZLuhutxek3DB5G2Y3E9evSk84A68rIHUCj9nHgo6ZnFGllnHRB449yO7VBPOsV/AytNzdcsoaDX5q/nD5P2EmYjEgVx/mK1MGa2hGM3FleEKTqKknKqLmPQl1zgjmRhKMDuGJretF1aaDvxyZvLVN/SJ3oNya62kObcvi3ztUZBAqqxqS4SBAEBI1KP++Ugf3ZdGVQvlNz3rqWwTlZ49coP41yC4BRqu13K4q8PvlYsgl1s7j7oCPOe6qaSfRil/+hXyeWGUfuR6ZtwdKIc1knoyQLsJnd4t6e8GSx+ilQVOiGdwGnVRcbdNBB9ttnOQOkJ0al09a5qcN2O1Yd/X7JyDb/qZTZNXBKakTpN5+J83XeJxlWqkIHgkos5pDHy13nFKurnKoJfBLNC3/RndUoF9VQP6vYA3CiXtvpIlogT+Fn8cAgTloSSFbX3wryr5YUtuLgtDGqR9ImOahb4EbCdM+5difhy/OdPsVP5Rnk3gt0PjNTWYd7mmQy5/4GYSbiRtruRn/5rzp8SXpVJxGk5N18KTJzpbMM6njElWG+Z91VQK/y/NnrnJ/hXMjYAQAn6fg/RMzXxjVXqey0IrLMY72l6tIpjZcZwjgwzPwJ5LJNb9s9YBFp5wX8oabHbKVfWJ2CftWxUB5PZ5stDHy2xA8fhVmVh98+oIoNUls02D36Gf9cI0e80av9hbhBW/LiO0vBG/xK/3jlDBwx8lGD3JK9zQHLfTfS4/Liq9xQzAKw5HdsZHUD6cDZ80/dFDwUsP6T7HvcQ80vr9ErZZomXj2v88nq81w1Rrj2B0o2DFr27wvbt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] kho: bumping KHO_FDT_COMPATIBLE to kho-v5 breaks v7.4 and x86
  handovers
--

commit 1f27673393b9f75ea6e781d9cb78bd71876ac9f0
Author: Seke Kazuru <kazuruuni@gmail.com>

kho: bump the compatible string for the bootmem rename

This commit bumps KHO_FDT_COMPATIBLE from "kho-v4" to "kho-v5" and updates
the outdated "kho-v3" comments in include/linux/kho/abi/kexec_handover.h.

> diff --git a/include/linux/kho/abi/kexec_handover.h b/include/linux/kho/a=
bi/kexec_handover.h
> index 2f4fb9c639421..6f12f5037ea5d 100644
> --- a/include/linux/kho/abi/kexec_handover.h
> +++ b/include/linux/kho/abi/kexec_handover.h
[ ... ]
> @@ -90,7 +90,7 @@
>   */
> =20
>  /* The compatible string for the KHO FDT root node. */
> -#define KHO_FDT_COMPATIBLE "kho-v4"
> +#define KHO_FDT_COMPATIBLE "kho-v5"
> =20
>  /* The FDT property for the preserved memory map. */
>  #define KHO_FDT_MEMORY_MAP_PROP_NAME "preserved-memory-map"

[Severity: High]
Does bumping KHO_FDT_COMPATIBLE to "kho-v5" break kexec handovers between
v7.4 and v7.5 on all architectures, as well as v7.3 and v7.5 on x86_64?

v7.4 already shipped with commit 8ebd2eb87f50 ("kho: rename KHO scratch to
KHO bootmem") using "kho-v4", and the KHO FDT layout did not change.
kho_populate() requires an exact match from fdt_node_check_compatible(), so
v7.5 rejects valid "kho-v4" FDTs from v7.4 (and vice versa) and skips KHO.

On x86_64, metadata is passed via SETUP_KEXEC_KHO (struct kho_data), whose
binary layout was unchanged by 8ebd2eb87f50 ("kho: rename KHO scratch to
KHO bootmem"), so v7.3 <-> v7.5 handovers are also broken by this bump.
Backporting this via the Fixes tag would similarly break v7.4.0 <-> v7.4.y.

On Device Tree platforms, early_init_dt_check_kho() in drivers/of/fdt.c
returns early before kho_populate() when "linux,kho-bootmem" (or
"linux,kho-scratch" on v7.3) is absent, so KHO_FDT_COMPATIBLE is never
checked on direct v7.3 <-> v7.5 handovers anyway.

Keeping KHO_FDT_COMPATIBLE at "kho-v4" preserves wire-compatible handovers,
while the stale "kho-v3" comments left by commit 0349ff288705 ("kho: add
support for linked-block serialization") can simply be updated to "kho-v4".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229150506.1644=
-1-kazuruuni@gmail.com?part=3D1

