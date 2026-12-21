Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA2DD606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 15:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KDky/zKv
Received: by kanga.kvack.org (Postfix)
	id EBB2E6B05B5; Mon, 21 Dec 2026 10:03:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6C6E6B05B6; Mon, 21 Dec 2026 10:03:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D827D6B05B7; Mon, 21 Dec 2026 10:03:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AC6186B05B5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:03:26 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 32392161496
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:03:26 +0000 (UTC)
X-FDA: 85568308812.09.F4B30FA
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	by imf25.hostedemail.com (Postfix) with ESMTP id CFF58A0018
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:03:23 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="KDky/zKv";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf25.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797865403;
	b=vC9kbPSJTjxqxoSH9YZSMwLWOB7FHz9wlvbnfhKpq5wXBZj6k7NLmBbsECgiyWDkvbnPGK
	JxYzdUq+mxM8vZgCIIrEzLeoQwBiZlbbVTW4DZx/S8ABXt7Z3MBHUpf06jVu6o+sbGw42P
	tX+M3tqNg11bCrRJFnXcjGQasjc9ykE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797865403;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=958HmutWpf4bNZgwy/w3nuSW1miWrAGq3wpnIQJaw8M=;
	b=DrRhus/pWyw5y4ji0BWxgJBshCutdnqn9tOGb/LV5surqAL+BLJczB4ynVITEHwv9ERHRb
	PctdjpXDg457U0xqOSUWZBLgH5IOWQUbRn5p0ZAm5A2jzj2o9qBerWj36aNKa5TAWHYsPU
	dW5ONdmqqBoj2UX0+eF7RBU04FzPYZg=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="KDky/zKv";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf25.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so10588555e9.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797865402; x=1798470202; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=958HmutWpf4bNZgwy/w3nuSW1miWrAGq3wpnIQJaw8M=;
        b=KDky/zKvH/bh3GRPZGKUghhwmrWcwPkKdBW5R6lUOvDkpBjUTaH94SEcgIka53A52p
         vlrMesZR/XlA/dJePrE6yNDzex2OrNCBSrdBTM6ieez6G0EIv5JNXrX2SnUfsbzsrJsa
         iVBFdiejDU4TbkaML9x5mgMXApzsX6gprq9ss=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865402; x=1798470202;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=958HmutWpf4bNZgwy/w3nuSW1miWrAGq3wpnIQJaw8M=;
        b=t8VfzOtlGeSwdak/uSsy+yflypmRDpVy89XiFcg5AepVBuwGv9fvva1AGf7Qaaanam
         11fGf5X6OZM68iQSIaJGRXFt3CSMZRY2QODx/63ZmqaX1UyMHZcgEL78PmCmctRlLis3
         2a7IeBaqNzL+NaruQEm135iYIXq0mzOwpeyU3XhcvZvpU0xb54nvw1xNmbLFtJg6+IKy
         EaHAJdZGxyDmDnVHH1iJBPFuPjX+4dGUEP5zNATPe4kLMqhm60/woa0zNp6rx1mKMfiH
         zPeAdzVoEkYGxKcnl2LgXoJEvhF3imgWXH/1k06O439O6UBKXQ6UYkTyz/fNZooFkyaV
         Vx+Q==
X-Forwarded-Encrypted: i=1; AL+hErEMS1anAZs3L6UfbiLIR4V9JrRGXGoLcXM917gmghpIPh00L5QuvT6FnyW4c15xtmtqW079Js9L9A==@kvack.org
X-Gm-Message-State: AB4q+uGK+9BYkY6CWfq6Z3FcSjlT0PEDgKxaZC1LBMSOQRFxUv046sEp
	ge3wvrl5pZdCgN7YTPu4dWFJ0YZXxp1lH1as44tw1F3oo5c6XdziWCpiysNcTfwI4H8=
X-Gm-Gg: AZFdTZdv5IaQXou9ZunFOVQ3rm6g9GmHbAZo8k3zqb0NSFJMuUPFbKawtOui/hvXMJa
	3vusLM4r9RXIeukYLjewzp3Prgo/CJS6YIQVPos73IY/L/FVwHKUNE24IKE24Xils5nsF5hzN73
	AgyxyBewMUwxZY1RHNeTAvMbvkZqF+w82CBlZh+iSItLfRZcrsCrkBKTpYK6NtBGZQIchq23hfu
	FeMsKRxf1vJFEKvT319gdNb+W9SA1bFEoDXDVi9nJ5o8Ppw/xNMWOUu7jB8YUWHX9buj+VdoYNI
	oyCN1hpc8Z67ay7UUziTBsTN19u/lwqoFRA73ULNbUi2ZN2tVKPDGs3PR1dqCI/8WqI9XkkWpxu
	hvoVmTdogApUjCjzdMruUE6BTT6BcKNEQpIaUjl8pnYq16WFAAdohDLz/mzBJ94013LrbJJNKjq
	MJKsoi+ptVK90hRWZnD65D6OM3n6ILbQ73UuyYzvXTiP9IfX+si9kyz2HjVHpKRnvyNygSGVijS
	bWD4+FqPz1jOY1cxvRC0kSoSCyzCYbTdOhlhYH/nJuNnqo7Qe0WULMy2vVLUMuxRg7hXSYPD+Wt
	R7xmIV30wbFxv/EFYw4zWpFCAES2JkErUX54QhbfqeHedacAHB5oplnwNMwc72VQO5HxD88GbIl
	J1EWacIzxP14oLx2L2KtSAluB9s3esy47D0jDpYkyzXu7TWoapgFuFSiHWf2OTc0y9rTe0JVGw1
	6YokLvUCMrr7/dxF9ckJFBz8pUA5WUs9aJrBn/xA9qDTLK7o4lTyIH6iJioBjyFCQGEuH8GzhmE
	HBvcQb9tw==
X-Received: by 2002:a05:600c:3acb:b0:4bd:c1f8:d00 with SMTP id 5b1f17b1804b1-4bdc1f80e5dmr58386755e9.26.1797865402518;
        Mon, 21 Dec 2026 07:03:22 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm63618125e9.13.2026.12.21.07.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:03:21 -0800 (PST)
Date: Mon, 21 Dec 2026 15:03:19 +0000
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Suseendran Bhaskaran <suseendranb@google.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Mukesh Pilaniya <mpilaniy@redhat.com>, kexec@lists.infradead.org,
	kernel-team@meta.com
Subject: Re: [PATCH] memblock: keep KHO preserved memory out of free range
 walks
Message-ID: <ayk_t3nJwXeXdOU1@chrisdown.name>
References: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
 <ayPp0TtJqktNFyEa@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayPp0TtJqktNFyEa@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: s8o6e9hddahxeou3wt11mb83cqbuteeq
X-Rspamd-Queue-Id: CFF58A0018
X-HE-Tag: 1797865403-828495
X-HE-Meta: U2FsdGVkX1/lxKHxYMIQDRlrhEuUdyF2CBmhbFUYV7pCXgCXgDxss6h8bS+/9oqyqPTDuMaVfnkHMyWvBZLvWpzAG71RfylbscEvGJgjZtYWBMGAHpD+rdE8x8nYUnuGvzdKfDJvLV+Lp1NdwUVoDSCQqbr+W5UGJaEQ3CUpZrRoWKEQWkRoX6a/lIVglTmt28vo9Tsm7ydquIzrewM3VNZO5uuKlVp3b/2d3nmKcx/lzv0rqqdX3O/R4h/CL1tcM/xgCBjo6blgeqpQWab3tbmZGrx7QeWZNaYue82C2A6L6hX7kzG7r/h8m20hObLKl9WhAPb8VI0B8aIyu1wyXkAfAmm3KB9ohQwM34OajEqiRNT5/UxIYFzQdB+Zi1+8uvZApSXsW6Z0EN0I+E1hPtk6/Zy2H868MnXYQ2N/PDHse1dacgbTAp01ksDl0nIyXcOgQT6YH4Q6iqGiogh5WyTvnRXo+j53uKRshH2IftEl98gjqMPQbT8vXP2hnWIgI7S1zjHLK9PtqhOF41No1ginGdGkSnB3nAZRW43ElIU4GyEHxlsfSxUZ+S+2XxAdBocoiQGgQ2qLwO8Sw9emM2r8ZhM+TiDctFehMcLLlq0SrbJops5iAvA0oyiXRs7AX2Cjlnib+w5Xqlvhrx31ELbeaKec1UtboyM4/MwRuxPmZje6LfgU9fVg5LAAW19/RrKmGCe3kMoKnPE1tj851W50fvJhNp9q42iBPiSAb4I5GSGFtHmSYVb8tKa6YN6n9G9YH0zTBySLuLV82mDPD+ZvTHvw/4N+KyDhSnBMXl3lFAqLVBejhPH33+MHq5hzdjyT81ej9jg8d0kNcykcmTi1I1UyIUjB3Y8hcE8LuTrI2JxI52PgRmO4U0/uHl3kmz4D9Vrl4Iz3dLqN3qq/gZg1pTjMs77cktr3+lvpzpsqCcwjLjm1dZvQUSEyFCKXWmm6a4TN4wdxl58Ge7U
 /nHxKma8
 2an88jfbJ0n0THP7mBcs4GiCOC8hAZ9hYtmDHnQTvIyW18AiVvfPV6y9+hj39LD3eHVePcBi6n+vzpoGji18wgqrv/Gcais8f5i+fYq5hmlpOh2EidZ0t0zMvJ5DyuZD89ZCWrrPk/dMcyXe9KNiYcFpTpF7QqTrzDdGOcMBLdiyIZ5/wjIODvebRP/69i9tvQfHL/xwKnJvqEYXju51hkgPSFMCcR9vAIeBks2Yb3m/nM5s3uMptv7BkNHBj9MrIJUuXuAtBsrKG67+9ffXOfZ2s09Sz1TjG2plqT6XLi3hjwe6BIxGulSLo1cnSB+UNK/8clkyqMHouRGHB1RGQDWLFE0Gca05bhyoobxYNiYMNZpG2LGIKq7odsaCm4twp8/uT6DENLptRUVEsmK5AHQqoE4Z+55laQBK6u8Zmn5xdqoO2sfiF7BwJzj4SIqz6juMhUl7M99XKzb3ORZwzs5SPzbXRxmTS8+JUCkkOwFZGtNMCsNQX8fc8eD5UbH8WhI9nZ0zcY9pkPwtqvcIcpgaqiK7cFd6uyq84EYzI3o6BRU4GkcCHZa+V2PPhLfmYoL77pph+dtKFsQ8ImGuzD3tU4LXUsSygFO3Kom6F+NH+CTTrWeihHie2VIOP7UC3pLTK5fLbRvNP3ux+CEtG1SIvEbIzukWGx1fkvCtlxu+TPYJTpNTAmSIk2YlIzFNuI45/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Thanks for the review!

Mike Rapoport writes:
>I don't like this.
>I really hope we can hide these details inside memblock.c.

Fair enough :-) I'll keep all of it inside memblock.c for v2.

>As I said in another thread, I'm not sure calc_nr_kernel_pages() should
>rely on for_each_free_mem_range() at all.

Makes sense. That hunk is only there so that the hash tables don't come
out smaller on a KHO boot, so if your cleanup gets rid of the memblock
scan then it can just be dropped.

I'll send v2 after the merge window.

Thanks!

Chris

