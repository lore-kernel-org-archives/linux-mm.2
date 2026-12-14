Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62AC5606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=PIidYgao
Received: by kanga.kvack.org (Postfix)
	id 1580E6B05B5; Sun, 13 Dec 2026 22:58:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 12EC76B05B6; Sun, 13 Dec 2026 22:58:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 06C806B05B7; Sun, 13 Dec 2026 22:58:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D0F206B05B5
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:58:46 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 34AD3140230
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:58:46 +0000 (UTC)
X-FDA: 85541232252.14.8D75AA4
Received: from mta22.hihonor.com (mta22.hihonor.com [81.70.192.198])
	by imf21.hostedemail.com (Postfix) with ESMTP id 1EC7F1C0013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:58:43 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=PIidYgao;
	dmarc=pass (policy=none) header.from=honor.com;
	spf=pass (imf21.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.192.198 as permitted sender) smtp.mailfrom=wangzicheng@honor.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797220724;
	b=RLKt9pgzG51cw5MZm2ioEmABdZyRHuQUW+4gDPJc9VisDhq3alijI8oKetIiWWSNxc3oSa
	Zrw5VGUFarwzqMgfero6fCoT+wL+sc0K7aoTFQb4Lgkeyar62gRzqNplvVwsKJQhMwpBx7
	ORLAp+BKRFgMpZFckPrAkG3kJgorBIU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797220724;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2zAW/MMaTSP/a/IRcB0RwGN0F+F4sGACEfKcsb0DJhA=;
	b=gGA7mNwH/eYWn0rut+7g0beCK44JsHwU6ZkVAmtSfGKqmi9Xp94RjFpb7rIVEcqR3+izn7
	T0cHwtwPXAK5MBJY0XgLOoO1MgewLSNnjZe+SeQ5yNIqywqA/BHJy772U3c/bVDRH6amiF
	/x5w3XiRjyzOq0UnqpmLURvDLhopJP4=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=PIidYgao;
	dmarc=pass (policy=none) header.from=honor.com;
	spf=pass (imf21.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.192.198 as permitted sender) smtp.mailfrom=wangzicheng@honor.com
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=2zAW/MMaTSP/a/IRcB0RwGN0F+F4sGACEfKcsb0DJhA=;
	b=PIidYgaoAmG+i7z3PLOAPb4jPHTzmaIyw+JMEFF8vL16x898dZSVsSmpzVRtF/ty23TbDf1mY
	8YBQNYVRm940HLfewn+qHdCMiwL61YctL+FwzxP8CCf7uqbKh5TyDjs9tnFVDoGawQpmoeM1S43
	d50SSSAgudEhbK1trPlQaWI=
Received: from TW005.hihonor.com (unknown [10.72.0.123])
	by mta22.hihonor.com (SkyGuard) with ESMTPS id 4jnmcw4JYBzYp6w8;
	Mon, 14 Dec 2026 11:58:40 +0800 (CST)
Received: from TA012-1.hihonor.com (10.77.199.132) by TW005.hihonor.com
 (10.72.0.123) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 11:58:40 +0800
Received: from honor.com (10.144.5.36) by TA012-1.hihonor.com (10.77.199.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 11:58:29 +0800
From: Zicheng Wang <wangzicheng@honor.com>
To: Andrew Morton <akpm@linux-foundation.org>
CC: Ridong Chen <ridong.chen@linux.dev>, Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>, David Hildenbrand <david@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>, Qi Zheng <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He
	<baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao
	<yuzhao@google.com>, <linux-mm@kvack.org>, Ridong Chen
	<chenridong@xiaomi.com>, Ji Zhang <zhangji1@honor.com>, Tao Wang
	<tao.wangtao@honor.com>
Subject: Re: [PATCH v4 2/2] mm/mglru: deactivate anon folios into the oldest
 generation
In-Reply-To: <20261210233825.5f4a420baa118aaba1755dfd@linux-foundation.org>
References: <20261127031110.1034854-1-ridong.chen@linux.dev>
 <20261127031110.1034854-3-ridong.chen@linux.dev>
 <179695513296.1693072.7105032761120722304@honor.com>
 <20261210233825.5f4a420baa118aaba1755dfd@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Date: Mon, 14 Dec 2026 11:58:39 +0800
Message-ID: <179722071980.624582.15112710983160273956@honor.com>
X-ClientProxiedBy: TW004-1.hihonor.com (10.77.232.85) To TA012-1.hihonor.com
 (10.77.199.132)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: a4c5cb8o9eeuqdxtbw4y6eixatqa3k5s
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1EC7F1C0013
X-HE-Tag: 1797220723-421734
X-HE-Meta: U2FsdGVkX1/8IpkALKGp/n0YWcsMjXlkhXahTr21CmZjGFqLNheu8uvzF3Euwc5o1z9qDrlCPkrW8CjmVZK6rhiRJCRWPpJ+FfAO8VbGSQMFrF+utnjwGm8Z/VCfVuRFGND8/RAAINCgOr0IWPwnIF0Hz8v/jDqTIw6PFDmsGguypBmk+UfMNXOZh/pPwBlAXYwoltrNhJ2tSjVCNXyZ1NBaPC4BibdCFguuOmwDp5sQuEZJZYrF1OkmBMkcK6HLGdvoKqm1ZzKXxValfO1uoYI4D6yKlbLYWvYUy5NuAOUlAEu3BekEgFbHysp+IDEdZXKCNgBVE3nO8bbrhM2uJM3cIZsdeuOn4CkXuTXyH2riOUzRuwbL6t7gmZ5OZ+K/gqkc6WncCHvRLATfGO7wkfXfYL88vm6AngiouoEwy8aD9NMjHsrUFuDt8l+fxqPP2sKW5a4D55X6d1TPesREMUebA3pibA77XDGVjIzGanTYq/RH9exdtZcXOH+OmPoZIdmFkjd+SiuDK+WVWDYeqZMaGObZyPnEUgf3pmD7CZvW2doGV+hwpjIF62WvBNQqoqrXV/sGDetT7tLnlM+hSszEN6cej69VRkcs0bYheDpIHvq/pO3t5bmQusBfDkBY1lIJsJY9/FK2W2RnoUxyAItawVVoKUz+vADo2O8DEYLJ8ghIx6Lbosrs8lZdix1PvLn5Pdl+vLDPREwM7qOQwBPheQ6MkWsbFg3vvkFFdrERKjXgYCrRH49LmA1hxTVQh/xwyMVHf4RKTjz0t4sOE7+Ef/XYjaV5aTSlu9dUeRVDvDGf8x2r9cVPFJtnucVbZuMfuOjPyxLl0hULDt/zroRET0Jc8DQxxUGPsnqwrPp+boK8rL8SV/a3nRkuN7eLz2hYMhDWVPFXzr19c+LV87U98pnvu83nPCWocM2ZhLf4287wWYD1NYUBIPSmh3WeBs2WklRc9nucFidteU8
 llVn0+rK
 X/tfSw0bFTU2V601w2ipGnx81vdfzjhAphBoOnj6LkBZJHWXNW5syUUTHrhLofZgw2KYjgbgxz04M217qnKugmK+TTLO09bcqOeREnIpRppL5ptFr+Crt4YUbV5IZUbB9fnU6uaAW+29zYQhle2w9nzhCkD1EwRFGkEPZugRMPr+xa2ApLkOF1K/f+Ez041oLxpLBDx3nERrsdq5BoR5TmZw6b01b4vqH5UrLEYjH+xSExyT99L/EwCAyP/SOh3e+nx1gDvjoU3xan3T4usfH+153+XjIkjM/9I/Pq6l+dbB431LV+KCmGwyCW4yOU7xfuF3IV91Ge1T8qG7rDDe/a6vFPCOYqIwqwtB7cGudor8MiT9oAzU5ptfBOLTVWBWeN1K3203KAD9G5tuY6iIYLuoJUKRFEQXFHUra+xo4W42PVjK2mlkap+r9WDWROnOCaVqoiRb0JqF5JuhfrR4+/hmA5B+sIDQhHoLTin2eNBrS4JXz0Y+qZsyQVArg/I5SeeqK1Uw6Ume/0is=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew, Ridong,

Agreed that there is no macro-level benefit.  I found this while reading
the code, and it is clearly a corner case.

I still ran a quick experiment in a qemu/TCG VM (2G RAM, ext4 data disk)
to see how the two trees behave, with kprobes on lru_deactivate_file()
recording folio flags at entry.  The second drop_caches is the trigger:
the first one leaves the victim folios dirty, and by the second one
writeback queuing has marked them PG_reclaim.

  sync; echo 3 > /proc/sys/vm/drop_caches
  dd if=/dev/zero of=/data/victim bs=1M count=128   # heavy IO load
  sync; echo 3 > /proc/sys/vm/drop_caches

  # folios entering lru_deactivate_file() with PG_dirty | PG_reclaim:

  before:   46 per round, stable across 3 rounds (of 5491 calls total)
  after:     0

On the before tree those folios land at max_seq - 1 via
lru_gen_folio_seq().  On the after tree they land in min_seq on the first
pass, and the next deactivate_file_folio() early-returns via
folio_reset_lru_refs(), so they never re-enter with the flag set.

So the fix does change behavior for this population, but at 46 of ~5500
calls it is far too small to show up in macro numbers, which matches your
measurement.

Would you like to keep the fix in the tree, or drop it?  Either is fine
with me.

Thanks,
Zicheng

