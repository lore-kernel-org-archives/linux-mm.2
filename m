Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1CAB2606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+2OflrK
Received: by kanga.kvack.org (Postfix)
	id 1F43F6B05BA; Wed, 30 Dec 2026 14:18:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 17F2F6B05BB; Wed, 30 Dec 2026 14:18:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0463F6B05BC; Wed, 30 Dec 2026 14:18:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CE9AD6B05BA
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:18:36 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2D94F1608EA
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:18:36 +0000 (UTC)
X-FDA: 85601611032.02.85FC523
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 95CD4140013
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:18:34 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=i+2OflrK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798658314;
	b=GwLTYuPV3dyJDHypW1BmQmMa/G7gX1FPwkb1+lWx+pJY1CWZcgifxjjhgCO/wUX3ubgoqy
	UBke8PlobvGpd0kqJ+752zYlg4B/S5K5WVA5L+227O3hgzB0ZsNUOskg7Un43BT6G5wM+4
	yNIljz6BAOc6ftoIQPGn3rDT1XWIK4g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798658314;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I6Y8jRuRWy8CVMwIDzoor8/PtlFS31lMd5JH9xBVLYc=;
	b=lJgv1TDdQQOUcgbx+s/eE+4OKwqcft8v1f7QacI+ScQLqhFV7cDUlauTH/8IjLvqDTnfXB
	k4K6QKj3a2Qmoct+WF+6E7/SJaL6Te3DJCxevhVs1zplXzR0qJKbjl6Ggxc0enjgTie9pr
	HtaT3pmQ1Lbtl7rz/NqRvOTKfYgAqIo=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=i+2OflrK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B1CAA43287;
	Wed, 30 Dec 2026 19:18:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0351F000DA;
	Wed, 30 Dec 2026 19:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658313;
	bh=I6Y8jRuRWy8CVMwIDzoor8/PtlFS31lMd5JH9xBVLYc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=i+2OflrKCIrSeq0/74nCQZTnbJluGzx63DFqdIyMSQZzMSRk/cdAuXueVPzLBsvLB
	 tr1UI49AoSMHP35gUgcERFubttcErOlyOhdJQBYiKTdqu+A5fvYxF+Z4EwZXUG7qhL
	 hR07BHAJ2sAahbtyVGskMhxoi/2cxVhHNsk+93fph5JkcrWVp+qwe8/WAoR2uhR6Ta
	 guoTsEHxrmEH54LgGSfiysHCG40AOwUhDBJyJl6AYMSpim0tIQoN3ycBkk0ap4x/yG
	 n9mVBwhG7qs2UwwgManDhGkYwbWLV2Gbll5QvLhbxpSMhjsOBpA38lVN5g2eicVvvv
	 Iiz8VOGfuJukg==
From: Roman Gushchin <roman@kernel.org>
To: Vernon Yang <vernon2gm@gmail.com>
Cc: akpm@linux-foundation.org,  kasong@tencent.com,  baohua@kernel.org,
  qi.zheng@linux.dev,  axelrasmussen@google.com,  baoquan.he@linux.dev,
  hannes@cmpxchg.org,  mhocko@kernel.org,  roman.gushchin@linux.dev,
  shakeel.butt@linux.dev,  muchun.song@linux.dev,  harry@kernel.org,
  linux-mm@kvack.org,  cgroups@vger.kernel.org,  Vernon Yang
 <yanglincheng@kylinos.cn>
Subject: Re: [RFC PATCH] mm: mglru: make reset_batch_size() lockless
In-Reply-To: <20261230103725.3728042-1-vernon2gm@gmail.com> (Vernon Yang's
	message of "Wed, 30 Dec 2026 18:37:25 +0800")
References: <20261230103725.3728042-1-vernon2gm@gmail.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Wed, 30 Dec 2026 19:18:32 +0000
Message-ID: <7ia4zetm1ss7.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: ha5tsxip7icikn1mntywo5ocqojmyti5
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 95CD4140013
X-Rspamd-Server: rspam07
X-HE-Tag: 1798658314-622159
X-HE-Meta: U2FsdGVkX19cs5M0TBOwGZ3ZSyiubBxUJx6spAZSTcCFG67YL50c1YTDCE382LMuSotACrBFhx8CT3zgaYd0+GovhIqbJU3Sgyg/V2XDoC+RY0Xk/nyR/f/qnWlORrLmmtGes2VTNKSdRWOgXO25LdD5V1EslVlrA6TGj7qAZ//C6Xvo0oTtqVRSDmw4Mv7Jlz/oLO/XywwtxKb2bQeczSsFl985br54K23UDbULlillAns/BSO3dc45H/ngVOXrJ+9hbLY2RFWiJyJiiGZcAVH9BlQUDzXdmSczi3V1GvwDIVJhb18SctVcTjPA0jPIV68wWCbtjOAgHI6G6Y7bH0oXn3ouoB2UWEszbludvLos95ibegKzHNPBp+ri03xApnDQ0LqckMQk1x2epVjFzD6wQHoJ+mtKSQQsP0v5wP4mUJTvWMb2IU4eC/VFcs/Zh/dh61xsCVlRvMif/PmuiQ7+zEvTFEpTlXn3j20mULPxa+Z/3ZWLyCAtlU4xqEmhh0nPmWNR1/DKVXePHri0leHVP2lxodDtwGp66LQLWyBjuT8MmDlJ3aLn+OxqvLps3ZIsww1dSPM0ASS/UG8MN72qNXJtzHAt+nKC8nqsfE3D0ujLm64/zHjnOzRnKUX5oMAQ20Kn0f42W6Ac4tiJKReC7V3bh0svb8uEc700q7sUq1BfswnOZfNcPK/trFdzfeb+UfdQ2DS7lgUiE9tDgHhavald0UOz2/ILF7pdm67GKa32aCKvcoEcqapDXEEmrvyK6ZxyjsaAHMVk2CbeqXPBcHFklqa7fWJXnNwVoxjE6qG/HAmQ3w9YIn+kY4v3+voinrt5CIU4Jp4VmQ38O5zcIPwoQxSQrXyBIUIYgKB0aPJf5DkqN+ozHPHWD5Yv5dZplFLoycYmeI12/7TNlAZ1GOeLh3xqM4eqA/fXmAnxnQaiIcdffepYy4w1zhsD2N5fgGFv1Dp4I2+kKbJ
 DwNXh0Uq
 njeXo7fX8UReIGtkR8vzZ9gneQSg6M2FOWdda0DSGFsNtiTGz6rz+kgdeI9Qp2skD+MoatzSgd3Jj0mAU5efOU5SwUtzbZILhE5P2gUhfNLmIZlAXoObpYNxFLru92UJFj9ER21erJNhfD9/1v67JUpTa3AA5pWO+kCmvB3FVwhXwgYWgW4wybGNgcke2cKsYEh1IXjWM4bO30l9Zrnd7QctBtq18ZvMEEHC/NK5KTv0P5XDAHMSQA7tZhFFGsY77nBl/tQDkJ1ahc6gBASpMwaJdU2uGQ627PfBbTx6cpc4cffZ8MTVxnuN+UZpejeTTmIYpI4zJAJcJ1FNl2Vypa0xYkhdPq+ECQ0u1EfBMQGmsuZzgMxj4p4XfATJsOfjI4vHTKIceH20jd0/uS6hQRstuzJRybY73WL23WHicbmWReuF/0cHI8vzoQKbSzv2QqUW3FOvpKLHz4ywj76CX0NpUKfI0foFaVNuPap6bcD9skRux/vzmXMZNWw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Vernon Yang <vernon2gm@gmail.com> writes:

> From: Vernon Yang <yanglincheng@kylinos.cn>
>
> Since commit 89f1c798647f ("mm/mglru: make generation page counters
> atomic") converted lrugen->nr_pages to atomic_long_t and
> commit 2f024fd54c2c ("mm/memcontrol: allow update of LRU statistic
> without holding LRU lock") introduced __update_lru_size_lockless(),
> updating generation page counters and active/inactive LRU size counters
> no longer requires lruvec->lru_lock.
>
> However, reset_batch_size() still acquires lruvec->lru_lock via
> lruvec_live_lock_irq() even though every counter it updates is safe
> without the spinlock. This causes unnecessary lru_lock contention
> after each batch in walk_mm() and after lru_gen_look_around() in
> evict_folios().
>
> Convert reset_batch_size() to run locklessly under rcu_read_lock()
> using __lruvec_get_live() and __update_lru_size_lockless().
>
> Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>

Acked-by: Roman Gushchin <roman@kernel.org>

Thanks!

