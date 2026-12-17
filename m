Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ADFBF606A332
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Em87IEMG
Received: by kanga.kvack.org (Postfix)
	id 680436B06AC; Thu, 17 Dec 2026 18:21:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 630FF6B06AD; Thu, 17 Dec 2026 18:21:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5471B6B06AE; Thu, 17 Dec 2026 18:21:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2C2806B06AC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:21:38 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 929B3160409
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:21:37 +0000 (UTC)
X-FDA: 85555049034.30.2AB3730
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id B145C4000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:21:35 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Em87IEMG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797549695;
	b=WoxORluDoQb+k24wJi3Tk30B6yYz3pQ65TglUWlb95Xp7SMWLqy5ynA0eoZQLEsHEBwZwh
	hyOrfojD41n2AFDP5Tnmy4cwR3F+ADhE/NNxsWpNUQXaPVAsMe6bswxa0aG6Kqzug7vHOe
	US3Bp+WiQ+Zt2kM+Gm1y9ZPMDJ/rRmw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797549695;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vOTT1ys79wNIp33rnt7/Ktsc4+FHAge+IfMC8R9q1n0=;
	b=Zc1DctoqpI8E+0ZLaKt+KAdCuehDzyYzjhZyEl34mhk0omoVCW8imzPFEh8IqpB2kwPjxu
	1gvdYPS2DE4eLQ+aXd45bglP3/4xKYzV1vqJgwBv24QXEKlWEj/9xB307ueUls36RlL0cW
	xW4y9/b9L0nFUSsB1WTs6Q0VdVw5KlQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Em87IEMG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AF2606118C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:21:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6903F1F000DB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549694;
	bh=vOTT1ys79wNIp33rnt7/Ktsc4+FHAge+IfMC8R9q1n0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Em87IEMGXWHEo5XR5sXP7dNJIYDwSR89UTPh1Dp1RCM0uloxqZCc9Mp4S27xgQBGu
	 KR4B9vnEOHGTxMRpEWXgo5YOkyOF+20j6gNsqBpXSDQp1ZIw116azChxuSRoHP6tU0
	 ni+XXF1SFgartw8QgPbOo4/rzU4uPiV3aTrKGzEVAV6Dre0wp1aOzjJBJXqnkD9Kad
	 DVZOwHxw3GoxomcW+uQeBAXO9zGas5oSiagWpsUpXOiBrtkPgAaJazrOejji41e1GP
	 OQ7+lxYaebL8nLBhJtU/EIs+TlpTnjrGi8ql1tf7NKpxFb0jjZMjYm3am0wQdcuGqT
	 W1dUqo+d97c+w==
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94b0803169eso151212385a.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:21:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEIVinyfNe0IBj2YfF0kn45OwgqnJE2zTYIxmQ04m4XPxXUZ7/nCe0/V+xp6ZTvUIbqdcztY9SIMA==@kvack.org
X-Gm-Message-State: AB4q+uFLDTECNCJV4DOdllpcPLXw7536L5ke6l5GLYNCGm3LBpGTVKnb
	rTfxD58E3YHTnQZsmmrlJadcwmrX+gCdeP93feV5TVvRkb8dMXTepZwzDlwbMBRIukq420aL0Mg
	orQLXtD797q9zUEWZI3+8JvZP1u3PjrM=
X-Received: by 2002:a05:620a:a29b:20b0:949:730b:53e9 with SMTP id
 af79cd13be357-94f11621837mr502968085a.31.1797549693800; Thu, 17 Dec 2026
 15:21:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797540904.git.chris@chrisdown.name> <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
In-Reply-To: <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
From: Barry Song <baohua@kernel.org>
Date: Fri, 18 Dec 2026 07:21:22 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
X-Gm-Features: Aa3M54pMYiPASvQ_jYB5wJgEeSn9oTNCRIaOdMcn65ZQh3LfJ28CKtg7S1xwDHo
Message-ID: <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	"Liam R. Howlett (Google)" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	David Stevens <stevensd@google.com>, Ridong Chen <ridong.chen@linux.dev>, 
	Thomas Andersson <thomas.andersson@gmail.com>, Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: fydof1m3c6qo1kybkannnfsqsgws4qq5
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B145C4000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797549695-347374
X-HE-Meta: U2FsdGVkX1+WXBdk1qQN60Qsln9ojtKX7r4hwUdwe5+McGB52F0dG1qvEJ4/7mKqYExdKHSdR+/6MpQFPPmyUGEnZbEF19h8tlCxsjHTreVQlfltHx0O7cHGwnA8wg+VnnM3tikDUPXbX5hgCw+GVN4UOKRDXlfiErrgoVbVx1TbTmZNwv6mDa8TfDeEuCGd+P9VZaoWw1qigU0GzOZELVq/aJxasCSwc1aHNHSDTtwt1TGF6JVupnaL6vKhoR7pG04IJ3LEfKJAKQJlF3jrlVCXvBmK6xYuMxkfhJGWEHzPIeo3Spwb24+whZqe5oMcO8Xb6umt5GX2esMsJ6cXqvlhAHIwqKQrsue6IReZwHayhGft2b4BfXkWUWpsZvb1jkAx47W2xw2ENbvIFxp4z9LsmO9W6K1evUSw5iPjTnWveTG90b3TUP1iOoyF9x7AgT+mtvNnSIhBap8FWBTA6/sJLci8oTpw0p4ociy/GxQ2vEFXwRA298aln//xyK4tESayFiu3wALx4XuFYuTyJ0UoWlwoILPskyfF7uAuNqxoYieACcm6rwWI6YDTj1z+R/GHojftyUx/CWygb6pJpbJp61LXxEVC7bnbYRBW1UnH8pKQnUHFypRYryGz8OhLDXr8nqQo2M/SOmLcUtpBhHmUwtMUvRREboeDC4wciqfqsaTZ4bhnZgZTFMjhVsjjA7WO6HgARNLkJetFvYFfSsK8BpWcBuxncyHE8l+n3o0OY1rRsNQWbmdLqJcjzALlbbN1NyQrv7HMLMbyI+KwcEyf2mhb3HafrtN64a3Lx5uhJsyqrYxb0mo8WfwvkIk6Y8RNg0CeuNJZEEQlKdV01bxSNrsP9B3P7jRdM1lgHMbOlMMHROHn669/lUyUQBmqXLo5ZGwT5z6sNXlRvvrF8TEKuAdEZjHzBbHlhJQDJNTvFDuELyOB0GgCEh/n81uyqxnm6i3obGqRrAN+MR+
 vxINrM8O
 8gmj8BQ8n/YRF5kre1c2kDRZf7xLHWrvgA6gPqgER5bSG7ko7ToXDFxfdCN5hBE9oei+RZ4JmpyN3ivCB/FNbCpJXcHiTsvLAkbwtKA39irUsB+R9pQeff9d6rQMVF5bHSQCWkk8eV+H9/+Dru7crSJFzdmd0LaDQufhTF5QkHvA3z6viZDs4imO+AcFdT61IMXLWQ37z1TFXDMWLczBZrMOzFWZm2I1gEkLmCTU8K0nLFhUC1HSkZPgCpTZgSMYUV7raqzEMuaTFNx64WMvyquZnII+jj2uLnqECACzS2QlX7bDXRhtR9xgmXxr8M7FlOp38sYvXLM3U3fXNO7S+Uen+dG74SZRaxgpnoVapIuySLaGl0X6c/egAhgD62V6yaPKlOshCBLIHm6rxKplEeDOX3rN84V88jHVjoL+OZWL0ItWqsZJ1Bqhl15w5oxSYVMh5NVyonOA0vFpZiGaXC9zhvFxN8n3ovUuS/9pCFVLE7W/JsiwvxGzsrMDgBwhgXc2hcNq22KTA199IALTLuJbo1MwZK/ny8Mf2tykH7MadfjU7309pEP29tfVoVSHwf15vdGFGp6+d6iYDQARwU7fVaCB3NxZ+1AGTZpIbkCrPgtWdJyp7C4xooAQdwUsC8dELow3HDoQF0hO3WblI11RDrmUIoNo0dGi9k0Ffbv6/ofU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 5:01=E2=80=AFAM Chris Down <chris@chrisdown.name> w=
rote:
>
> When direct reclaim has gone through all of its priorities without
> reclaiming anything, do_try_to_free_pages() sets memcg_full_walk and
> tries again. Only after that does it override memory.low or report
> that it has failed. On the classic LRU the first attempt may have
> walked only part of the memcg tree, and the second visits every memcg.
>
> Under MGLRU, root reclaim instead takes its memcgs from the memcg LRU,
> and the flag is completely ignored, so subsequent attempts simply repeat
> the first.
>
> shrink_many() only walks the old generation, so a memcg which has been
> moved to the young generation is out of reac. It also walks without
> memcg_lru.lock, so it can find no memcg at all while
> lru_gen_rotate_memcg() is moving the out of the old generation.
>
> This is not so easy to hit right now, but the next patch will move every
> memcg below memory.low to the young generation when it is skipped, so as
> you can imagine this is fairly important to fix now :-)
>
> Fixes: b82b530740b9 ("mm: vmscan: restore incremental cgroup iteration")
> Cc: stable@vger.kernel.org # prerequisite for the next one
> Signed-off-by: Chris Down <chris@chrisdown.name>

Hi Chris,

I'd prefer to avoid introducing shrink_all(), as it could hurt the
tail latency of direct reclaim. The current memcg LRU is designed to
reduce reclaim latency while maintaining fairness across memcgs.
Having both kswapd and direct reclaim follow the same memcg LRU also
keeps the design flat and simple.

One question: we already have a memcg aging mechanism that advances
the sequence when the old generation becomes empty:

        if (!pgdat->memcg_lru.nr_memcgs[old] &&
            old =3D=3D get_memcg_gen(pgdat->memcg_lru.seq))
                WRITE_ONCE(pgdat->memcg_lru.seq, pgdat->memcg_lru.seq + 1);

So I'm not quite sure how reclaim could get stuck with an empty old
generation. Could you elaborate on the scenario where this happens?

I'm aware that concurrent reclaim may delay the detection of generation
changes, and David has a patch addressing this:

[PATCH 1/3] mm/mglru: rotate memcgs as soon as aging is observed
https://lore.kernel.org/all/20261208-mglru-aging-fixes-v1-1-7005cc8d3f9f@go=
ogle.com/

Does the problem still occur with David's series applied?

I'd really prefer to address the forward progress issue within the
existing memcg LRU rather than introduce a separate reclaim path.

Thanks,
Barry

