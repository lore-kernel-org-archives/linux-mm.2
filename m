Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01359606A336
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fn2Z5sO7
Received: by kanga.kvack.org (Postfix)
	id C117A6B05BC; Mon,  7 Dec 2026 12:50:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC1776B05BD; Mon,  7 Dec 2026 12:50:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B00266B05BE; Mon,  7 Dec 2026 12:50:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3EC186B05BC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:50:59 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3F4C314094D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:50:57 +0000 (UTC)
X-FDA: 85517927754.25.873ED78
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 8F0FA2000D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:50:55 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fn2Z5sO7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796665855;
	b=vLA1hraB5k9/wGFjWxD4JFkyP5uxbbqgmeLGyZmd9N0Qx0kp7jnyYqoimvR+/Qu+va3olG
	hUiE2+Q4YMXbkdR1/rQwPnWmYdE8NEcZ+0Y0kjUWuJsl9LpD5daZVufWkP8O+Z6EDvGW+k
	9ut0PO/GjPRwl7bM80Q0WrUu0QlIBV0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796665855;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8BiK570r0xGyaZWabFuO2NEh8iFUjey8kvgvWW711C4=;
	b=H4d19T0sCZZSdFMwZgMgXY5K9RBCcIyySXPFRPpu+7C1GUok7ua4IJF/8YJchVTD4dECQZ
	SJDOOjeVtsjo65GAqZSLBXMdEopPJhATcKg4TLsPMpIl70yCGThwhLaxefcjDCCf2pJbXq
	IfTgo+d1UCfIWg0Wx3CTKKvalERc3ys=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fn2Z5sO7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 05C0261210;
	Mon,  7 Dec 2026 17:50:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E5371F00936;
	Mon,  7 Dec 2026 17:50:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665854;
	bh=8BiK570r0xGyaZWabFuO2NEh8iFUjey8kvgvWW711C4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=fn2Z5sO7FQnjcKCgCoVulT5cx93KbNn95H/jyN1bSmekx9Yvt8EjIWc69MyLHqQXd
	 6JbB0gWUwFqjjb049g7QPE0mzJurOqhbrdvZfkS84eXDWGFqy6Qa2QN3Dy7yBG2bIe
	 yVtVC1QBJK7EbQ28GuFE4EK3R+TGzTEMrODWUHJzxexSyRDTWWDjIDZVyfcKt6i5m4
	 bgtE0Q4vAXwJtwjiPQCl+4+4KJxqzSnfpy6yaakXW1f64IoUBtMgO1yJOEGcksMecg
	 +h7TGKvS0RenZ1BM+7NNsrkAVosVbS5fHyM/gwvA+lw8smCOosG4aAqq6awYOSr7+C
	 MGjHRYhr/e8PQ==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: linux-mm@kvack.org, kernel-dev@igalia.com
In-Reply-To: <20261207-do_anonymous_page_oom_label-v1-1-de9bb3db3815@igalia.com>
References: <20261207-do_anonymous_page_oom_label-v1-1-de9bb3db3815@igalia.com>
Subject: Re: [PATCH] mm: drop oom label in do_anonymous_page
Message-Id: <179666585216.3553.14790335980903473154.b4-ty@b4>
Date: Mon, 07 Dec 2026 18:50:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8F0FA2000D
X-Stat-Signature: b8cfaqhfx5fdostxtsyziskke3yqxqbo
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796665855-448712
X-HE-Meta: U2FsdGVkX18BSMl1ZZdDVPWXs40FfwebaywnlnHxnYVtJJXi9rtaF68iB6b9uzHKYphbMTLXSXy1GqaiuTQbG6xkPj9fuGEU1lb7b0AY2B7Y7Br1gzeGcqeRiODmd4dAI9WlIvaiOWAk9P/NYVlzSb5t804YcpDUFES82I+aimGgE0r2EUOtAsT4176ulA45PBCtWNMMfGxwqq1t685QUlo9ptpHgFr7opc70fXKXq/9i/CKQsaEfToigjZoSKWOG8cu+2v2AtOyCiUk4AIllnCgSXwgES8o1p4CRQ0esOYhgOsaGF/ezvrxYozy5lbPQ0UQvXchyiBIBi+8krq5p1ljGwMkJSF36mcsQgY4L0UB5dgOzeGZuH8HQ4/tLTz8vr9rRRoSbg6toDY86+PqOmBEox6lDK+OCvjlvIoR99EUfQuMpRGmo1MnMaBl8QjuHyylgbdZbjbiLeqyIFMXnvI7LvI5GfrHxCxnDwkIFm40H+XUxeTimmaAgt1mi9T0g++KKiYes/0d9qgin8MMBxAYMNt2oa4g5dT2gepc11XJDYMWNVXPMGbHjbTKbz9Asy3RhnjgefvR5/lsJV5JHIwKPnneatYDKA8MVduShei2taYgHVIKdAwJ6jn+iYz9yjFgsiX1QmtwH24bbBNitDlTBgqwKWAa2BOt1K70/iMFoALEMpbgIRI1IbqM65jxNmA21sx78w8s70SnAQT1TBSs9qwixJMlsNhPbsh74LtpphOentJsJwfPe5DCq6a7XiF8qIRrzTFPnx7VY7y+EvhW5wg9DyskA5HqvZWm61vsfvMCDuepbLacdm6Ry9zofMMQ1rkaQg8Gi6h+oQzJKQpEViQW7z8T6noLOLHamqI7MezskdodHLjO3pb0YWb00J/a7d4hfQHpV4IJ00KC25l38G2Q6Z7WDI3Kh4Vx75XbmXG2p3RbMBXS+5GNvdH9GnKZsuzRWeWM3ZLmj6v
 M7j6lOTZ
 s1d8+hQLKp5zFUoo0mdk9r+rGjdR4opC50QT4R2JqwAofrPG4TxlcFc9v2Sb2ZcvYWbSu8fb8aKww4BQkBZWTBjmnojZ6GrSRZnCimXv5otlpCXD7jj7F0a3khnNjlUOGpmAbphVfWM8FYa1+a9/dYRMw3ngT90GgJSvfW8zTYupKuhmqtOVMMFF/081I+D0nER5os9BsbAFhbYgmQvPVPHQw+lzE5MbPUQgEt+Xn1Ve9zJCt8lQmzCNTlsOWJU76ksmQgtZwvm1ZqUdt9yiTDihHCLvH48jMhRVoQXtnS+V9FlaEPTVjTlpRWMmOVAmwRkoxIJ8jtllv0SZ+QIT4Z33JTjAc08gaPu9oD6T3TdxojTMusV4oPDpb/YRKH0GAc9bBVmqmgrWvedZAgM3K5UmynXgZ2KAkmhwi+uJJgJdaoxN99bDTx1pxsQ0ziuz+IoUFL8B1TZe1fONqk3CgE/EaDDTPvHnWClZ0SbushE7b405XzatUCZIB9ow2zLCGELr/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 07:31:57 -0300, Thadeu Lima de Souza Cascardo wrote:
> Commit 085ff35e7636 ("mm: memory: move mem_cgroup_charge() into
> alloc_anon_folio()") dropped the preceding oom_free_page label, so there
> is nothing that continues into the oom label anymore.
> 
> Commit a373baed5a9d ("mm: delay the check for a NULL anon_vma") dropped
> the other user of the oom label.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: core-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm: drop oom label in do_anonymous_page
      https://git.kernel.org/mm/core/c/8bad3f8e

-- 
Cheers,

David


