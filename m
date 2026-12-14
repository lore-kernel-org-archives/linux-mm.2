Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6687606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiRPvxDU
Received: by kanga.kvack.org (Postfix)
	id DBBD86B05B6; Sun, 13 Dec 2026 22:44:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D92D06B05B7; Sun, 13 Dec 2026 22:44:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD0576B05B8; Sun, 13 Dec 2026 22:44:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id AFC616B05B6
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:44:26 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 422F412020B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:44:26 +0000 (UTC)
X-FDA: 85541196132.07.F29D6CC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 769B214000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:44:24 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fiRPvxDU;
	spf=pass (imf26.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797219864;
	b=2qASVwTHsKLAYBd47JgJ5nPIiTJIVkT/EZtcWzP3fViSQr7dc3Rc5+h679a0iIHWeBb9LG
	MwEehMpHZIqAppCPGu3glvARyPLg6gXgaLwgKLjWyY0W5YdNffrWhTXYWu5oK1BfAjV4Ud
	x1UNDkUt90QJpQFiU/4svA0blwPD2y4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797219864;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WtNjWvIeiIB2Pzv2igIN9C6vXdVVNGDDlFhX6CJvT0c=;
	b=cYYNqVFxzFswBqTJJuRLNL7nQ1RnVHb+qJHRgf9kfkkPXY9K1iA3yseI39GLMmevy44/G2
	4meDSxl3gLUODN6LgqPyEMFTfxNmbK1wuM4vz3X8SNvNJqwT2h2iyDHaT39wHNubep3QNF
	X+FCkzKDriWn1M4NOrz+UJ55etSF2/s=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fiRPvxDU;
	spf=pass (imf26.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C6B0C613EE;
	Mon, 14 Dec 2026 03:44:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCD7D1F01563;
	Mon, 14 Dec 2026 03:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797219863;
	bh=WtNjWvIeiIB2Pzv2igIN9C6vXdVVNGDDlFhX6CJvT0c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=fiRPvxDU5bF7MAFUDRz+pfG/zpG83V5S699tu239OcqmS6v0+KFfrc/XelADokqi/
	 hjzbLTGGYYd01MSQ67tkl1WLsAmPg4ByPn08DQckK/NO00OXtCBAMTe4F4jEvWB7VG
	 xmb0/odZoeP1Ik3gZKtN6wK6lnaIaChdrB692HUVlDAzJwrlzt6Neru8XwrRItQDDE
	 M5P61fW+cB4XPrNk0+tvMRhk7ztrRpgB6NASeZGpErYZEecL8RO9bNuKIYWgzqq8H6
	 dC8j/CzJwyyBP/R4/LLZkh/gaZ6VlR7ZPTOQKtGAX1XRg46iNuPcugBx1oBbmZHuXK
	 MjnGSH2fKeNaA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 0/2] mm, kho: count KHO bootmem in CmaTotal and in
 zoneinfo's cma
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 kexec@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 David Hildenbrand <david@kernel.org>, sashiko-bot@kernel.org, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <cover.1796006500.git.chris@chrisdown.name>
References: <cover.1796006500.git.chris@chrisdown.name>
Date: Sun, 13 Dec 2026 22:44:17 -0500
Message-Id: <179721985764.2127881.2660906411046790406.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=536; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=nTuKINoI4IsDJVeITxOu0zfckiNmhV3ddxCOf30Rn8k=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH2YVX2WDxcYZ2hFQOpk5xt3apVs4oe9zftrej
 wRu+/i2VVOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9mFQAKCRC7dyhM23N6
 3rEyEACc8bKLKIDq11i35Pwd4XDdzaj7rBwE7E7jFS4MGfq43cD3tdcazuUV/vHACSOmJ5y4cQY
 q0BO/nWMVYZXeVdtsjHbYZXwmy2C/5pY2H26BPLK3XATZJOepoV/v6sPYW+s4HHs4DET3XbweGm
 fLwx7N7kDbMV6bN1gxLDxtA1bIsosZtrDs+4QUxTGh5r8K9fO2o/6V/XYrb7vQG5lRfz1PbiTxr
 BXqVDo0T7wW7HdORmXsDMyFXdUr2kA4XznKew+ZZPoCcL/ZSx/oOf27hYPL3vJN87oNJl8etmpO
 s6PDRCcz3ymThr2nzSvjXRxckdpl5kLN05WJADg/w6x8Zd/ruE9wygYRcYT7SYc0L/U/MD8/yKH
 /Stc78V7Abf/j4Hmou+eN0//5vlTDcsknmJ4fmoPEcBG+A42+MyNBa0L7REDDH+H6FtVa4O25Q2
 LXjZPNZACtRsYt6EB6pbllU5//ppd1ce/DKUL/Xo5BWcgMAzVCc1P8QhSSxZE+qpxde6mjPtnCW
 voQs/r6oyK5ZxpZHLYj3GUlQStlLF1QxG9EgNicbtxHS73A1Sme/OhVpnmq38jHPHROUIvkY3io
 80Z5/kajxgKN+0iZKjBgqdLdH5QoLQcdIINIlnGS+owmMV9X3eq32Q2p8SrpINPEhg6ZoMpkSBZ
 nx1ZsD7l4pcZBxQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Stat-Signature: 3pppayiw1oqy6yi4w7fobtt3b6tsndch
X-Rspam-User:
X-Rspamd-Queue-Id: 769B214000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797219864-737054
X-HE-Meta: U2FsdGVkX184/J1EzOo5gMn6zWlRKjywv7/BTK2Z4jyHqsotZz8D8HLX0tdi7bijdf/og7IbsIFT19pkFunQ8LARRsrolHhtId4/rrI67fb9GewhhFhc+kgAo0xtZts1eHsMsM5awgcu6uIHvTAxDFDKAi0/Hj9aYyCcSo7hFmXxDOZTREynLwmczSexLsNgLd9J4CmLsscfEBk4nMPz+h5X4hap1K/5O+hZLlmeA/azwPkK5pjmzOR+XRvRQjvTsZmyFfygcFSPhmEFznjmuEw3/R/ASV39FiM6DuJNtn0QyCxVtMPbFS12gozugK+gA4nEac57z2bh6dl9eUERngqpIJAlA7RFkYe0RCOq/sGJj8XaZ6XfpJ7eTtrf/e6DxCl5i5DV6rPC/Wv799u9ovdbZ01Jcvu22PsxlhwgqXiKq3+TlKqd+dh+4ngWLGOFgMtJMfJY3/JB0D+2ew6VtJ1qrYmp7zaYESFbvL6WWHJIT7n8g98vngLIGEG4cfnrcBfW9EI0nWdwaLeJ/lJFgnlt/ATK1Zyd2ubUBDvIthFmWXsXaUdI0qoUoKtnkCe+Si31K1nwVXCAu7I7usXB5ZQD4Q8xke0ieoXMc2W5ILkqCAu0i+ftUtdC7jnKJQbc/ZKfqG8voc+jwuLPxo0ytvQL7HCsCWQICem+K5TIdBh75sx52Ai0AQSo9sdOznWPqLODIynKraV190q6F4X+oMScE2ff/zY6AUUvruhs65acoivxs1ic9Bh8KxV8TzcRRllnbNpKuvrY5uJNFIYRnZ1R1sJCxJbU8McsUEwbVfCF44HMLQHUHdcJDgyGQ85bxE195TgwJq7uCnrs7zp6jFmKs7qsh3WqaJDX/6VZoGjUGoA20NLK95ZeQ05F/8ORzZcRCfFzvKsnkc5jy3rE/bbyBd4C5Hr68vvHFmnkIUhPuOie4rZgKFSUbX8pJDx6XvAMMPP3EOgm/H1jWJf
 xi0feWUj
 +Ab9UL4ehNHO1RG21bMswTj8qX5nEJOSFZjvlte2rnsglKVyLvpyhOtDlZ1mU8BUxJuV3SJK/F+QMT37XOP/ZEzZGlLkVUKfThvuB6+KOAUOYjAiy0NDA+Wr6dALOB6f2JQhor6waXspPYW/Ux5OnIa4fyG8gkXRDxNqml1AcT4SaPPEiPUbJ/NSOTxWEQIckSFL7Osqn3CRDbBjodP4twmUlTdvETA/5CdhkNF9tCM8+/5IHMP+41KGR+re0NDJqNqurzcGWdBQDkW5Fi5Ua9gBqPWzVnn2mdB24PLoaWZ5wYhluIVBuX60eZ0o5H03RMZK2CRqVpuFoSOfhAEmDf9cbuflqIlRpPRkhBBevGTBZ69a3uUkrEGh0l7dzg9fMgJF+OIWMpPHW/6licL00OfzQSQwwl2dP19FwL+P+q9g0mC+Uj6395mpUTsruuFNOe4K0hAGw4xvo0qWwcPJiAKtZqg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 20:19:22 -0800, Chris Down <chris@chrisdown.name> wrote:
> mm, kho: count KHO bootmem in CmaTotal and in zoneinfo's cma
> 
> KHO bootmem is handed to the buddy allocator in MIGRATE_CMA pageblocks,
> so its free pages show up in CmaFree, but two of the CMA counters leave
> it out. CmaTotal in /proc/meminfo never includes it, and the cma line in
> /proc/zoneinfo includes it after a cold boot but goes to 0 after a KHO
> kexec.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


