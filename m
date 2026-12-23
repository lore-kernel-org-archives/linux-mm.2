Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94570606A338
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 01:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FU6HjYO2
Received: by kanga.kvack.org (Postfix)
	id AC6716B00EF; Tue, 22 Dec 2026 20:09:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A76B56B05B0; Tue, 22 Dec 2026 20:09:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 965A66B05B2; Tue, 22 Dec 2026 20:09:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3BC936B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:09:14 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9263DC052A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:09:13 +0000 (UTC)
X-FDA: 85573464186.11.59434F0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 01C73180002
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:09:11 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FU6HjYO2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797988152;
	b=K7Ec9P9Ge/fv9vQROj06SgFyjjFkD0n3zii8fULbZU2N/7g3+/K1/LmpLunB6NzEm/1a06
	45QhLjwNGO24g5sneFCinQSl3Czwe9uECPpmgvqU7hgcLHp+KNN4zwx/DE3WVFYaQSuWjH
	c06MCa9gjeNCJ5bqPAcCxO2I6KzdskY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797988152;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bvXQvAxcgIeambxbYvzxfrRC2qwgDx9BAS7yZVCXGw4=;
	b=pjDv0tTPTM+ovS2WEkgiefjcYL1HLmybA4F99sG7jZl/a55iKa9TCgnFaBaa3UHJMQ90A4
	vV6aqZ19K/WfJ9ueiDNNkP6UFFUnHqsimDBq6wVw4SjDBcDbCaxrs9GB9w2M3Q/f3EpT77
	yEkaCu57aI+m/x4v6tEWASDsJi9lTWk=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FU6HjYO2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 21C4643EDD;
	Wed, 23 Dec 2026 01:09:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15EC91F000D9;
	Wed, 23 Dec 2026 01:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988151;
	bh=bvXQvAxcgIeambxbYvzxfrRC2qwgDx9BAS7yZVCXGw4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=FU6HjYO22XAyUYu+nkVHUAEzFHuJqaGfqTvxAek3+bNiZnDR7SlDRnC/FxltK/VMY
	 agdyOJuJsrkLsktEBTE6aVHaHSigrgLp8CJAmj8Cpk9LGD5G/8QHHu1bbwL7QkwfHp
	 g2yahtIo6fN2Ekw17Sdb199RJ8MvnMo2pSnIbv2bfaI1G4MHtQMRfYBw9G2lAJTnuh
	 EctxBxLohEcLCaa107l/7RplY6EzrbZ6MMWVgAqaLtwplFv0ONvoy0hf/Qj3DkJHgF
	 WlnOnYjTwgCb7IoAwZC9XMD5nz0IzU+lwr7rg0WQIaUAAOBya2NCQoS+9fwpgpdcnh
	 qUqBENLOu866g==
Content-Type: multipart/mixed; boundary="===============6101101385890930005=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <dcfe723c2acafe056d7b888aed09bc0dc09f27da0d3fc725102df3e0e77f00df@mail.kernel.org>
In-Reply-To: <20261217155756.3506853-6-surenb@google.com>
References: <20261217155756.3506853-6-surenb@google.com>
Subject: Re: [PATCH v2 5/5] mm/vma: add struct vma_read_context for VMA lock or mmap_lock readers
From: bot+bpf-ci@kernel.org
To: surenb@google.com,akpm@linux-foundation.org
Cc: david@kernel.org,ljs@kernel.org,liam@infradead.org,vbabka@kernel.org,shakeel.butt@linux.dev,pfalcato@suse.de,jannh@google.com,rppt@kernel.org,mhocko@suse.com,hanchuanhua802@gmail.com,baohua@kernel.org,wangzicheng@honor.com,ast@kernel.org,song@kernel.org,jolsa@kernel.org,ihor.solodrai@linux.dev,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,yonghong.song@linux.dev,emil@etsalapatis.com,brauner@kernel.org,jack@suse.cz,adobriyan@gmail.com,corbet@lwn.net,skhan@linuxfoundation.org,rdunlap@infradead.org,surenb@google.com,linux-mm@kvack.org,linux-doc@vger.kernel.org,linux-kernel@vger.kernel.org,linux-fsdevel@vger.kernel.org,bpf@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 23 Dec 2026 01:09:07 +0000 (UTC)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 01C73180002
X-Stat-Signature: 4mdhjj4oi4q9ci45a5xbb1ydi1bdi5sz
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797988151-513728
X-HE-Meta: U2FsdGVkX1+r+uICd0KKh43tS/dCXjBffs2OeUKqBeC+z2zNxSi5uB/z3IcaZJQv6c3MtR/Ej6/DB3irhwMBfCha04lNzIGoGiUclxmKjVA8YAnpLcwTbyLrumQ9E21r2b49aqB1jS+eb5jB2WprO2P3WBTdjg0s6Z4Vg2+fRqv/btiIgz0uPxIT0b/7VsLKiKR0LE9Umjdpjrg5gBpgvnM9QfbUI0Sqz57I5L2FH+prGXivqCWutfPrF/EEyHNLOahMfekLnlN6WqDTj/WHdaQGIBy6qWH+ya8nEh+B75pp3P2ocHO33Ce3ECyVIRQc4NQYf1EtsAmod1kaktaTWeBbDvoP3A+c1K6w2ZIzArAhXoeZ2Yi4vZWXaukWLpi5gKPmrXXHwprXGSBb5Fh/UgDpAqupHsL8vV30/jLF4DOOlmVYlw4PI9q0rVXfyRlC3YAOt8aYxHmtrAHVZAbIHj1LVJHNmCvDsmfETZ7xx4pDq5PYDTYcwRMTb4OTw4bHjcU8L0G9Kpe3Ce8BvxRGd3CJajLOPr554k2zUdoevI+IA0Z5gOidGKlrmZmpavX0u5kdQjVc0kdN3Jsaa8bJddS1ZeENnpkVsQt1TaEj+sJpFJAuMmwvMz9JVSSSWn7gG+qdqviCbXpU+9w39MhB7DMAeUFoBubN2k8NhHohvn0A8hmQO10RMiVb5JjewDE3tYFudoMRwyU1HAmaCXlCzj3igTbXhxho3Bg5wzDldHZkaI4GhDvoE1ffO1j5C63O06/5Fyyh9oav+QYNqk5mt2p53xLBkAIq4F84WmjXT2PC3VxmvaEP0j4zXA2o9MD/I6um4HKiJpRMxhIkcbNqHDZDp0yhk1gEW+/lhBPSKGg+zxvka8CxZJ8iNOnL3Btwie3YHeF4vxlIRdLHjTcDLIAADMGWmvZGV3zE5HcndnmK9aRcQfelfEUB6tJ3FTfN4bkDRlxfl3H87Y8H4Nl
 tgJtp+Zq
 cXru2j1rtvYLQB+8yAgfs3FtSPM5PqGjSzuS1qYfwzaRur72musa7m3QlC471qegewT7IGAhJStltmtMtVliQt2AO0JnvA6FDAxrYxzSl6J38a/uBZKN0FfuSvBQiUqeW4PkmS4vj/qbuf1ByYSJneAuz/Z3VLgyvt3PnxJWzBOhlrGVrlxwT5iUpgW0Ag02kggYC5NS2ZYwzfYWfHFgZCksAXSRQEK9c7CXIBiUtmGEkyYTzc/pG74dh+Yh8L8TzHjGvBmDpeTxNGUaeHET64TJHbXE62CA5eettk86knBr3hKbniyNqNlgDR04bjV8015EMgli1qeB8e+XyvPq/3Tv+lOrTcRgEFE4EKfOO/sUDaISM3XUVNJIn1PC8CmSIWB+iZfDawdTRRCdHT0MIoGCWx2wUdfbMWnKWifm9LA7i/K3cPqglwPNavVxfjhpUf0wWEwZk+ad0iZSfxpHrN3T6g+ib+yUDtRE/pA2ib4g07mZntgJ2U7EUGMZc3JR32zwLbijP+oyCa/nQHlLQvtnMsgiZVXMTQj82F2gkwb47QqtIfK/PMoqyKMHARyrPViGvKoQskHcyGsWuZ2YNYk/4omMnJoapo6dTZ4xcV+7bJgvuKOnOOAwLtw3MNbDhzIXy0lLx/D+Ll3yE10CfXntNoKxZ/JMe6+0/vPzuchCnotPamxVjZbGxxCtfisNqE2siMrm+a3xwdZvmyzBgOeiC3s+kahnyynTFdKgPFspEgA4rYZaqmqOJ7RMnce0GZ0k8u8cQRJWCwrw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6101101385890930005==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm/vma: add struct vma_read_context for VMA lock or mmap_lock readers

TL;DR: Design question, not a bug: vma_read_context_trylock() still duplicates
vma_start_read_unlocked() and keeps the mmap_locked fallback, though v2 review
agreed to share a helper and drop it. Was that meant to be included?

> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c

[ ... ]

> +struct vm_area_struct *
> +vma_read_context_trylock(struct vma_read_context *context,
> +		unsigned long address)
> +{
> +	struct mm_struct *mm = context->mm;
> +	struct vm_area_struct *vma;
> +
> +	VM_WARN_ON_ONCE(context->locked_vma || context->mmap_locked);
> +
> +	/* Fast path: the VMA read lock, without touching the mmap lock. */
> +	vma = lock_vma_under_rcu(mm, address);
> +	if (vma) {
> +		context->locked_vma = vma;
> +		return vma;
> +	}
> +
> +	if (!mmap_read_trylock(mm))
> +		return NULL;
> +
> +	vma = vma_lookup(mm, address);
> +	if (!vma) {
> +		mmap_read_unlock(mm);
> +		return NULL;
> +	}
> +
> +	/*
> +	 * Trade the mmap lock for the VMA read lock if we can. This cannot be
> +	 * done without VMA locks or if the VMA has too many readers, in which
> +	 * case the mmap lock is what keeps the VMA stable for the caller.
> +	 */
> +	if (vma_start_read_locked(vma)) {
> +		mmap_read_unlock(mm);
> +		context->locked_vma = vma;
> +	} else {
> +		context->mmap_locked = true;
> +	}
> +
> +	return vma;
> +}

This isn't a bug, but in the v2 discussion Lorenzo Stoakes pointed out that
vma_read_context_trylock() is very close to vma_start_read_unlocked():

  This is so close to what vma_start_read_unlocked() does that it'd be nice
  to avoid the duplication. ... Then this simplifies to
  'vma_start_read_unlocked() but with a try lock' ... And also you can just
  eliminate the mmap_locked stuff altogether, since you're _never_ holding
  the mmap lock.

The suggestion was to fail when the VMA cannot be read-locked, as is already
done for mmap lock contention, and to factor out a shared
__vma_start_read_unlocked(mm, address, try_lock) helper.

That was agreed to for the next revision, but this version still open-codes
the lookup and locking sequence and still keeps the mmap_locked fallback in
vma_read_context_trylock().

Was this change meant to be picked up here?

---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51210123307
--===============6101101385890930005==--

