Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78133606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 20:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKxCYCEe
Received: by kanga.kvack.org (Postfix)
	id 95F806B00EF; Sat, 12 Dec 2026 15:02:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E9496B05B1; Sat, 12 Dec 2026 15:02:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B09F6B05B2; Sat, 12 Dec 2026 15:02:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0C7676B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 15:02:39 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1E5B5160CF7
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:02:38 +0000 (UTC)
X-FDA: 85536403596.08.C79FB2A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 84C9B40013
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:02:36 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UKxCYCEe;
	spf=pass (imf17.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797105756;
	b=FPD0/Iks30yIAJJB8EJ/CwUB89lkH79e1qlOpk3zJ89eR8hfh8JEqGdGqktvr8EJ9qoEQz
	GZ2Un+S/IIEIDkO2OzJj7v83YB0tne9LZrt55/1PA8EGNQrD1p8esqZlNzF24tWdldRlwR
	o95hJoCgu5WkBQkcOMPqgP5gTYds7Yc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797105756;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tIzRNqPp7mB1dBx5VnkPYiPNx+70ABpWk/e3zT1m3IA=;
	b=lwoatLNj4vN+BuGbYYMD/ehXX8dpCqsRaOgrcOlmVJF3+ZB6+DyCnzwLsybWlt/rbqwlXG
	Giscxuz9rEasl1cqy7BWFDXx4gNUbKzEdfqKA8VcFiQwvn34rnyhmyyxyrPn5kpAW+6GSH
	nqHX+lWozi2L2r9tWxvJbzBGhSzg2rg=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UKxCYCEe;
	spf=pass (imf17.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F35560F2C;
	Sat, 12 Dec 2026 20:02:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FBBC1F0156A;
	Sat, 12 Dec 2026 20:02:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105755;
	bh=tIzRNqPp7mB1dBx5VnkPYiPNx+70ABpWk/e3zT1m3IA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UKxCYCEecCz1HetpTZvSdt6ljmrwv6Vx190TMM3YDxzbX1VGTWiUqrA6HwN5ymPP1
	 OkdA4WjJktaDBfP/COL1n4Lj+AmajP5jSQhMZdZvuJtDTgRhF3JCtJcpFO+QmWBgup
	 PeiWaIUGrNvnazFelOaKXJmlP3+jiI5wddhQD8g5z794BlhUop3NHhIrwYd5KbT/RQ
	 EZGicq6FbrOLEKrIjfmfQBkR7VOWpcQXIH5BDfuaRMLgOJdYD2gZUPzkxygn0omKtM
	 60jGAfgwLacevYi/qX2aIbD+zKQ8MJ/qA8qLYVadP+Tg44aJtsNc3Xpo3CDaM1tCZf
	 byAAKIOSFNeeQ==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
	SJ Park <sj@kernel.org>,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 6.18.y] mm/internal: implement mmdrop_async() for !CONFIG_MMU
Date: Sat, 12 Dec 2026 15:02:06 -0500
Message-ID: <2026-12-12-1-daily-reply-0022@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212160448.159894-1-sj@kernel.org>
References: <20261212160448.159894-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 84C9B40013
X-Stat-Signature: 3tz4y49sdr3d5z6ibcahtwsezyr7d8jy
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797105756-173127
X-HE-Meta: U2FsdGVkX18PGRMh8HCozXQQ3QttgwMXcT9JEngssbdQwLTUtQma7B6f4OWqSLW2Hh5Ifwsw87rFGGgGpomPyFDAwQyKJ9MaPF/i0+PCdP3NfVIAAfYrmp03WYhI9pXInReyNT6OsGfJkj6tmX5J+4PG2xaPkgtNHeG8R5HcvhE+k1sha30MmkjBMaoiwcpq4SDYUpg6vKBeidrGjrP5DSguMHgsH5rxo2nuQ8tZ8I3AxqAWWXixcT9B4kX4CORBquDLjpYGsMQdaep+XwJpfUrMs9PZZJjc1+HYWXHXO7JWIXdo1K1XUDb+iip42z4revbISSBYSejYs9gia8CpKq4EL64KkfoMkUIqDly/DdaTzTF30AGwM92wc132eEuTv/Gogy34B76sucigX3cLezc4dlYBYXQP2X5ym50pUGYs3U2/PCU19DNJshPfrMEBwzP8oJlVR1lbVK/wT/lSaV8KRXQ0YV2o/g83DCONF8U6eoX/WBAXi5kMYGZmZVDI1/GBgcmzqnlh6AZi7EUdWp7J0vxfnzLVZO6xsrZFEI+8iAJyQWrjGGNJWBF9XyUuFxI9x+Pv4B4hyPjCZj3yqDic4QXjcgA561lhPv/98YGQKVLoSoY/4F+b/ro+rCqI2cKvuW3+zKIQJo4ZYprHe6X/yKnsnrwfgLegnu1HZPdO6d/fu+922CyBRhgXQG02pzxAzMF9GUKtuNJ/sXd5CCWVw4fHJVD+OqhxHCvj6eWjdk2Ek5D6ZcESO8h09mXUj8aFZK+tENq7qAvP3IRhJBvP5UQcQr00XVVbBu/ZOrJrlR///QLlLCPjcx/TMJcnj5vldUMr6KlpHA7iOSWChG3G7z+mNdegWSnhN5iDRmJr6OMKNsg++OV8kI1AQ1k8dz/2o/qtJMf4f0BGGNj4NjG/nhhKID1Agn2Ux9NJEnYsO3SSe/hvLnK8CN/zWaXoamW6h8Z6A7ukwh/hiNz
 7HriR/cp
 xC8Mepyw0i/sRPjBqSbM0CUekx7pZ60SO4HA/db1WpF+W3dmUU/EYclIJ7d+W1mbm9I+QrWRoZAnY8ErYVU4eYZPcMED7WnvX+XaksVMlmfzzNHNDJWM11LISSAGg+SgynGm79FKUSBqxgJfauRjz2pX51dbD+xQvQJX+IUeF/BpaTLxNEF/ammWFTAksyXeVBYNV1nxl1+mBo8kVLk651O+0gTVzTMPMpn0qooLMpDsIOY+9OVNYNNqcN0ys3xhpyz4KgugZi5+kT6e7AWy3KEIXpPrIAf0Ae+P7qI7xtgK+LwoI7JuShlAGGcPWcLT3ttyGQnADsxusn0rQWpc2xmD9uX/g3uh2Lg5UeLD8zVtxbVPJ3e0S3CKDGvzNBICGVqc4Fhoh7+atgRzrGORw6fBrOhAUlqd7z9aunp6P1YB3PIW/OZIMz9OXAi4zcjhz+Cliur/ND4QOGgJxjGEHGb4od1g4/wKlA6yx2/Vy1Ad5re+/XN32jk8po8v7tfxYh8W6T6UXyxaNqEE3TxjLgA7OvQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +#ifdef CONFIG_MMU
>  /* mmap_lock.c */
>  void mmdrop_async(struct mm_struct *mm);
> +#else	/* CONFIG_MMU */
> +static inline void mmdrop_async(struct mm_struct *mm)
> +{
> +}
> +#endif	/* CONFIG_MMU */

The empty stub leaks an mm_struct on !MMU. mark_oom_victim() takes a reference
with mmgrab(tsk->signal->oom_mm), and free_signal_struct() -> mmdrop_async() is
the only place that drops it. Before this backport kernel/fork.c had its own
mmdrop_async() that really dropped it on every config, so with the stub every
OOM victim's mm_struct stays allocated on !MMU.

How about moving the mmdrop_async_fn()/mmdrop_async() definitions in
mm/mmap_lock.c out of the #ifdef CONFIG_MMU block instead? The file is obj-y
and already includes internal.h, and mainline has had no such block there since
47e725702b0b ("mm: make per-VMA locks available universally").  I haven't
compiled that here.

7.3 has the same layout and the same link failure (7.3.9-rc1) with its queued
copy of 44926897b6c2 ("mm/vma: drop mm asynchronously in vma_start_read()"), so
it needs the same fix; nothing has been posted for it yet.

-- 
Thanks,
Sasha

