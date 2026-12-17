Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B81F6606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SKeYKrhf
Received: by kanga.kvack.org (Postfix)
	id 386726B05B3; Thu, 17 Dec 2026 01:59:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 337C76B05B8; Thu, 17 Dec 2026 01:59:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 226576B05C1; Thu, 17 Dec 2026 01:59:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E5D316B05B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:59:58 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7B325A77B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:59:58 +0000 (UTC)
X-FDA: 85552575276.23.F596B9F
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	by imf11.hostedemail.com (Postfix) with ESMTP id 8E58940002
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:59:56 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SKeYKrhf;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.222.172 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797490796;
	b=K0zszs4HbNv3N/Q1zRR70RDkRjuaqJCadE3Z9/ArF6YI0Bm3meO1gOidsr+4qjhfZ2WtO+
	xj4I+dlmiwLkdnrlH386Pal8OEUb8A5PbtGNvngN1d8LXIoGABtw33JQxgQ/2KAJU46HXj
	UA19GPsd49aoeH0hi8PrmaYxzRbzKGY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797490796;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=6KNY0huL6ViKSjB8L4bxAirAGz5cSStxp5eH7qS1AHE=;
	b=NluQplyjwcC7Z4g9MRu3XdRN8/8iXJiePqVrUnsV3RT5C0hH+k7MwFDi/rix63qf/8CTwa
	J/sq0qAzYppnWmd+pyNwqtmy6oZkA2MHAW/nBQEqxt68u1stvoL82rvUFq6AchQ6AClaeK
	4Szm+jdsvguo79cZGPmPQnZTToAMsSs=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SKeYKrhf;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.222.172 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94a7badcc59so47697985a.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:59:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797490796; cv=none;
        d=google.com; s=arc-20260327;
        b=jNK/+uWl7P5Y2atsRnMYkDelIV9KAc1X304vxWUw2txRg7YhUhuBYpRkIo/1dUMHwr
         aA9F0g7ShXFyuFjzOMKmTXp2gI9gukXNeRTbiFnsAQoWfI5DkJvgNzQv8qtUG04LGpsW
         CRNQ/x0vB/2RkZEzMya14GqZ3B0H2LMp/hZ7uugxiCULk4FVZGHpy1KDSIT298T55R9v
         O/nGPNeyjTDFgvD5RR0iZDpUcCgN7sNI+Jk9g50BJcc1N5kd0ZlRB+42KUQKeR2yw1CE
         cCanVQX7x3O+QPo7xBXednKdieKZa5PXXUOtsH9N+aAp5f/JI55sSm9aYNBKBsvl1Xxo
         TD8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6KNY0huL6ViKSjB8L4bxAirAGz5cSStxp5eH7qS1AHE=;
        fh=q9FHlnJ5ad/6v9H/S8Kmw5yP+ULrMekDqCITmdX/rrY=;
        b=ZRjWpkP4IqES4H2e0LnjtNJYDe1lxrUdmqKfjTJNjLb/BGIJ3NcUu3Bw+EUQJ5kKJO
         jHvRrLLuy7K2sP9GNpLSmXnT66BYPZifOx3Ye+4SJeK6MLmy2ZMbdIebeU0f2fYEUH8e
         DprTsrnhQ2DeqaBMtrB8UtpYJ84MYY6i5QTR8nY1Md/CcRD5KTKDcsPNh/GlbdJ06S3d
         FV3/pfim3l27wHMHVKhb3rWSbCsKyk9I0wMp7/xWjTeZEf1koX/GRABi0OEYf6hnHyFG
         AdTdwFzkZlndoGk+AhP3vDAoalWg+QK658rp341Z01WIcE1JU9tXqZiQe1fWrjfDFb5M
         7Crw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797490796; x=1798095596; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6KNY0huL6ViKSjB8L4bxAirAGz5cSStxp5eH7qS1AHE=;
        b=SKeYKrhfvgaFUisKh+oFhUi0b/UipCw5VVx8/tor42fKs1QDEK5BC0ibK9TzSZgxIf
         W6/eMnshE6nWxP/9Y3I/ZXX8m3ku9SOuvoC0CdmOPBbgggkMCEyQbCe52AiNByDMFvxp
         xeRHbWfzf0NRI9Ctuo64cXk5SyvyEA7sOxSHfihW38hDYI0Med3PslH/eQmC40/vAUJA
         ahMzWqDbNap+1eElkHOYajNP+g3N17lZyp7OS8h9tiEKmCBCQS6pkIYjkL6BUxPlWQZy
         fO4N11mo62vhUayoaZ5i4GB95RHgQ/wVincHxViRjqelTfjOONdZpiLbj7pmzvKnOW4w
         H8vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490796; x=1798095596;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6KNY0huL6ViKSjB8L4bxAirAGz5cSStxp5eH7qS1AHE=;
        b=a9EJ/z7CmWQMuvDDVyO69k/1y5vChDsl32l080CftBPbyA8zv98QXkjb4CiL7d55RU
         qFZWliVNRtZBERtsGPCSuDW+NErunEbP9uHPybHsc3L4tEwk+/2LUhfAuZVvXgNhezwb
         ryB9BeoUghJGezw+KbRYUrlFF2XasQH4utEcdlWgRD93XjOgZl8pIKLSmT/tcCmECSVW
         wkrkZ9gijaz+okz3zAdXBuRyJ8EDaHJdvXtME/ljq0GXsz2PU9HJ9wJV+p615dChS0hY
         2AEqHjRHaCglS9tzOPm4lzfEWajs2Z3M3goaSLp6qwA7S9s1F0BmdG6z79yCL0j10gF3
         ZY1g==
X-Forwarded-Encrypted: i=1; AL+hErHHNzkJudAeYwjpbPZcFvyVRYkCGYx4T/3s5GoxeAsEAG68D0DS3PEuJMPfHLZCOuHlOnW+/h3KmA==@kvack.org
X-Gm-Message-State: AB4q+uGBKTa6M6Zw/YnjJapHQyCJj/9VGxokmtHmKq8wLNeGqT0OhkkY
	A41IU3gsNjx0lmYBj3I/0/FJTmwU2kFszSjX69Wz2oKqzLtbftbau37yGhmvOWtpdEzgpeLLNKq
	W96B8HEHTuoQACQG8iiyaqV5oZ/U0pHE=
X-Gm-Gg: AZFdTZddLZpGOneY+Q88eBvu1BZ5X+/hAEOqkyPm1djoxe8I0sRc6pbZs4s+AC82IwB
	RkJp/LP3nyE3L6yiXLtiMJjNEGO6GFyRYNK7ZNi4uj+SR7iuczub9nL37i10BlcVfbTe5HP3rwF
	DfFfm3Pp4dGnAMAbcCOb1Rkt6NUgu4NKWZYnu0df4//rmNuJs7bYQTvNvjrRnHji1QpGiCUGaVg
	tvKgmLQghr/dXXGTlnbwbONhZmeQWW3Xic+PK6gxzkoHLSelzxDguePZBu9zpxPreDnTU5wnetZ
	yC04ex6+K2O+eLnoxA09L1nIoKl1Qgx4hvblYlAPv9lJa8p1lg03I+PZOi/bqwLeZnSmHVGdbKW
	arIJ4hT/yv3lICFpHMLN321akSyOHw9yQ7+vPxtbd/ZUwgK9mm+Q8tedYDag=
X-Received: by 2002:a05:620a:a181:20b0:94a:7c60:961a with SMTP id
 af79cd13be357-94f11d04eb0mr89865185a.17.1797490795633; Wed, 16 Dec 2026
 22:59:55 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 22:59:55 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Lian Wang <lianux.mm@gmail.com>
Date: Wed, 16 Dec 2026 22:59:55 -0800
X-Gm-Features: Aa3M54oDHij2_DnZpWIXFDQ6FkQmElK-fdtcJyv9A6n5OOWGjA90Ayc63N0uwWE
Message-ID: <CAD1ZK4bFLup-aPQk_vJMncxaSL+3RDDvoXDL=Pc5tPSPVqmo2A@mail.gmail.com>
Subject: [RFC] bpf, mm: Prefer expendable batch jobs within a memcg OOM domain
To: Ben Gardon <bgardon@google.com>, Roman Gushchin <roman.gushchin@linux.dev>
Cc: Chris Down <chris@chrisdown.name>, Alexei Starovoitov <ast@kernel.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: nukk5gor4rwkymn7wkzw4fj8uh4jnx8w
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8E58940002
X-Rspamd-Server: rspam07
X-HE-Tag: 1797490796-197879
X-HE-Meta: U2FsdGVkX1+cRfvRBb+/+4f04/oqIwILLtSaLRoob/9EmnnE5EDDyv0uj1RMdXjC4/BitnTLNAGGaXTRBhYcHDY7UX07WXAoQ+HCTFKaiyY4h42FGEZDQtlUxw8p62NlMRBXEK78++ku0+PMJhb/9UvkLu0xYWedvSNWhIHyZGTrk/EEniy8+TxbGwcVllqI9j4Z+ljRPC3zbNku6NZzmAfwa7YTeo1fav7+0F9lV06l/ZvxL0pUATzxN+TnhW+CLS7I3yYKIpbDTgD3imo2z7HlmvfjlE80AUXOhLyUJvW2aXPR2BFIRpb6pZsKOSurSKx3/Kn1hlySRc3pUAyIctLOM4EWPW8xc+7w6xs/ka3k1RewiGGG+kgvruzqEKDFRsIeV5OBhsTbTAlCh+F12zbWWiQD1rGr52xD6d1MDhlI18Hj6NjQ/2CZg9gfkgFRxpw8YsKMU4+zXvtAq3NJTP0rQqraqrJuU7bHv7q0xPtomu3ea/kyOeaFB53w/XeBtTTAJJllu5GRIMU3M86pQL7HDae+ZfKXLE78Fh5KKyNjqOKbtOaBnFNn6o4wZUZxEwCmh1kM7W0lYvFusnrTI8xl5Od0WY3qaF9eo89Id9tQXwLdThr9BHpg5HDVcpd5ximj6lJY36N2SM3eKvnGTVo0RbUcfS97PPThvXVkCPtZQdtMOEkts7vE8oVz9EVJR9lgcOBcZKV4kzF3Fjrx5h5UZk14nChKydHSEVVk5AJkY0TSApjZZRBVEZ1TPIRdk8lxtsYvn8ixdLg2c7RKfITOEjsU1LePoc/7eiLnD3p6uuZBD+sPPXk6/ZQX4uSeCosFZyrlTSIZKvmYE2y+CRtsMAxZQun05qY24Nr6F8ZW0j1n+y9XxLiJ3EYly/ezhyLCaaIv9EqmZYKAGuffCVkt13mN1nOLzZPb/kGCYIuBXSbmFoewGGY1o78y6GR4Fvw1rnG+CvKMHkIRvNH
 D4MJVSEA
 4fyA/Bk31Ms0xdi0LXnGbvH3vDNRjeTlALizI+N+UR6VilA65Kt64uN9In3Vjw7oHNrnTYEKh3Ytt5mIGzekktDG6e7Nu7tL6yA3sC2bxJLvkmYw3HY51x6hpVykblhgIxGnXrrs4zoltUrPYQ/u3Ozk2VqPLUurZIYQ90DcujXWIA89Ggqe0p2ePIQFLlYM3Jc9aIbj8pjJ/jfjY8Sk/l6z6pKmLSibFWaSix3dbBpbv60EY1n6NkNVW38Wio61NRk3aomTI3dNzSBz3oNluE0qgudQ/05Y307+qZREQs+vGFjpRX7UAo18DW29EAvsbubebBpS+kFqKtMXaNcFfRGWwsTYNA7Sl/1Fv4qEBVXzQWKlxHbDY/g7RPQpXH3p3oS+Yu1u+wVt+7nxd1P0wek0Q8imVTtLU4dwgWmeEa1ldvor9QRnr25LatfoapwdBzLOYwZnDZkMKyp923tVULE8iHJcVS6Je6o/GhPfZ3xRlADZyWjzvxFXwyF41bmf1oGp+xLIr3VYXElKIH9QFofL1F1imqZh5IAM9CmQmfgynJ94E/rvSueeAMmOTPO8oc/Rkcqd4PoD6dvDxxuflbis+lLg2avtKtX1USm+6W6FHImRyrRLlk8ZyvPyHj8YSTGraWj3Uz3smpREmgwJstfWffFaYmsFMb+2Pix5aL0E4nMP/w2iojMMU2MhGBVtEYRaKqCLs8UBT0GibZqmXvaYifYUL6yG6uiYfCveCb+QKk1QugPqDTn8Mbg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben, Roman,

Would a policy example that prefers restartable batch jobs be useful
alongside the reactive OOM policy in v5 [1]?

Consider three leaves under a shared memory.max limit. A runs a
latency-sensitive service, B an ordinary job and C a batch job we
can restart cheaply. With A marked AVOID, B and C still compete on
reclaim activity and usage. Marking B AVOID too puts it on a par
with A. I'd like to express that C should go first while keeping B
ahead of A if more memory is needed.

I tried one extra comparison in the BPF policy from 09/13. A
workload manager records the cgroup ID of the OOM domain in a map
keyed by the batch leaf's cgroup ID. For a memcg OOM, the policy
compares that value with the ID of oc->memcg. A match gives the
leaf priority for eviction only if its effective preference is NONE.

    listed NONE, then other NONE, then AVOID

I kept the OMIT and task eligibility checks and the pgscan delta
and usage comparison within each tier. The list only affects
ranking. It leaves group kills and native fallback unchanged.

The interesting part was what happened on retry. With C listed,
the policy picked C first in both workloads below. On the posted
v5 kernel, B still died every time.

I used three anonymous memory workers on an 8-vCPU arm64 guest,
one process per leaf, separate mms, oom_score_adj 0, no swap and
memory.oom.group off throughout. I attached the policy to the
parent, limited to 64 MiB, and marked A AVOID. Two workers faulted
in their memory and slept. The third faulted in 1 MiB chunks.

Each row is 30 runs. Letters give the order of victims, so CB
means C was killed and then B. I checked the kernel log, wait
status, memory.events.local and whether the allocating worker
finished faulting in its entire request.

    A holds 8 MiB, C holds 16 MiB, B requests 48 MiB

                         victims           B finished
    v5                   B x30                 0/30
    v5 + list C          CB x30                0/30
    WITH_DEAD            B x30                 0/30
    WITH_DEAD + list C   C x25, CB x5         25/30

    B holds 16 MiB, C holds 12 MiB, A requests 44 MiB

                         victims           A finished   B survived
    v5                   BC x3, BCA x27        3/30         0/30
    v5 + list C          CB x17, CBA x13      17/30         0/30
    WITH_DEAD            B x27, BC x3         30/30         0/30
    WITH_DEAD + list C   C x24, CB x6         30/30        24/30

WITH_DEAD is a separate local change following ff056011e9f7
("mm: memcontrol: don't lose track of exiting OOM victims"). I
allowed CSS_TASK_ITER_PROCS | CSS_TASK_ITER_WITH_DEAD in the BPF
iterator and used it only in mem_cgroup_has_oom_target(). The
candidate walks still use CSS_TASK_ITER_PROCS.

In a separate two-worker test I saw PROCS skip an exiting victim
with signal->live at zero, MMF_OOM_SKIP clear and 9,981 pages of
RSS. Keeping it visible lets the policy back off. This still leaves
a window where MMF_OOM_SKIP is set and RSS is zero but the parent
is at its limit. I saw that too in a separate instrumented run.

In the first workload, removing C's entry before B started or
giving it the wrong domain ID restored the original choice of B.
When B hit its own 24 MiB limit, both siblings survived. Raising
B's request to 72 MiB under the shared limit still led to C then B
with the list and WITH_DEAD. Each control behaved that way in all
30 runs.

Ben, could we use the same job metadata as the watermark policy
you outlined [2], with separate opt-ins for reactive ranking and
proactive termination? A real charge failure still needs to make
progress if C has gone away. For a proactive request naming a
specific task, I'd drop the request if it has exited or moved out
of the selected leaf.

Would you be open to the iterator change separately? For the
ranking experiment I'd start with a selftest policy and leave the
built-in defaults and cgroup ABI alone.

[1] https://lore.kernel.org/bpf/20261209183232.2129429-1-bgardon@google.com/
[2] https://lore.kernel.org/bpf/CANgfPd-DjaKf+RQ76GNi6WfiuY=2n_DryM=ohXXPyPQuW9by4A@mail.gmail.com/

Thanks,
Lian Wang

