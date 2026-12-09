Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B864606A334
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VVrNHko/
Received: by kanga.kvack.org (Postfix)
	id CA76C6B05B4; Wed,  9 Dec 2026 11:23:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C579F6B05B5; Wed,  9 Dec 2026 11:23:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B6EC26B05B6; Wed,  9 Dec 2026 11:23:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 94E896B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:23:45 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 29C11C0487
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:23:45 +0000 (UTC)
X-FDA: 85524965610.16.BC9966D
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	by imf20.hostedemail.com (Postfix) with ESMTP id 4D72F1C0010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:23:43 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="VVrNHko/";
	spf=pass (imf20.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.137 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796833423;
	b=6ahPF4YR/17uQhHGGqqQoVUlbOKaZqtHd5Eo/BkeyVFJOs2TcIQlBNuKi8Ce4NTqrs5lC5
	dB0wrjN8M2Vq8t0ODTzTqwr7JU2x5+aJzbPyBooZ96QAUbyUOBHwDjnxv7GH8dV+siUBfl
	TTuRTDxmUrfuu8Qbdx01wOPc8d3RvpE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796833423;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ksLdRnedDCtza5MlMBGZnJodjSIxINdYy2Hq19VZQkw=;
	b=UymtrDGib9VOMlzrlU6ltEt8GEwKRkoIAnvpO4AKQ3JI+xdeXeaBMAV+JlOqS1st/Co5+V
	p1N6dtE/49yLrdeEbROxp4emfaT8ZGnXCjMvLpo1h9odoI8KnWsifarF3xAa3rJSo1zggG
	CdKnGSuyUwqnUHtk7++HWzFwMOP7sPs=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="VVrNHko/";
	spf=pass (imf20.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.137 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so7651645ad.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 08:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833422; x=1797438222; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ksLdRnedDCtza5MlMBGZnJodjSIxINdYy2Hq19VZQkw=;
        b=VVrNHko/8mhAc3pNTtwex8s/le+1He4p2t14OnXuLrY4Dg4Gc5A/C9byEHXi1bZpR9
         N29jO7S71yIQEKWjXQVjK13Bd14nPalbhC+hRknocSuvRHSqp8LvJ8LoFXLrB2FmKNoX
         WbCUlJdolJ9iN8QSnGIS2irYY3y00IAzjn8P8Ns1ZvRfoowN+vDNgq725DvI4K8LeqnT
         YUjicU/db9YVUAzsbsrrb2Rz2FaT5OelWz2Uacdt8uxs5RMQz7yeEf5JUWL6hVaA9iMA
         PB8M1dou/EtqEcaP43+BC2vdD5UggmsS0IstyOy8e4mrg+sicijPUWAB6zi8mPIqbj1m
         D1QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833422; x=1797438222;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ksLdRnedDCtza5MlMBGZnJodjSIxINdYy2Hq19VZQkw=;
        b=Hq5pNcsxqJOh0WCuEZXfnpaWAnOcyvn7owXl+4u/vygv8onOzv5HbMvh+7j5gJJCVx
         HPxFuoLk3dQVg2NWj2R1eBOPcP0ONNQeIJUY/qVhNlJ1ui0QLjyErr4nyjoCVxfN81VY
         tzUGTPSgjb3uhRPbj/7DDNJ+l5GCnk3FLG1+LMT1QukbeOn27kG9CffbDT8VIsOXNPb9
         bfQxCXFz/7TfFWbexrdXra5DKZnME8nubRR7PL/UT710xVclPU5iNifuwTYp5fjCr9Yw
         Or9yilXXlSWFdAkNYhn8msMKdjwGpErD+PnUlMdE3GWo8ar7HHGA/Uy48t7DxsZTS+DN
         fS5g==
X-Forwarded-Encrypted: i=1; AL+hErHEMDoNOnIzAp8C1e1Q8rtGiV3XpqXpOcYTJjzmoI3tK15RWeqa0uX2jmHpn1Rjm8hPJb/KWokzEA==@kvack.org
X-Gm-Message-State: AB4q+uGLO3PdcRIQtDBhWWwKE6jOxIekkJOM/WrTtjVsWHRt7o6utKtb
	bodHD1bHOxtFnbjhch/I3ruxO54+TYpc8y5V2NUMF1jaQFbboYqcpBI5
X-Gm-Gg: AZFdTZdOr7cxu1zPm2vxkENA1oQNXnT1TvB/cQSh0HrscEG+iHtsLOZhren6tTq29r1
	I1zKy2aQ88NAHsPAUVEL56W6sJsUj3H9+J+mU2Wnv9/BDsU+PDIp3NX5SJ3kDUc3dOo/V6M8Raz
	jhGoGrGwOT3KN5E+171cW4zxh1Gt8IqrmskrkQeXGUqPSzpAJo2XlRmwthcgQgbDe7rwuvZKAvw
	OBSWFeLsh5u7A4+GBEzAEGP5wfEMI8c/a5d8XBiQOcSyaH5aYvrhWdrncPy5uj22K6BtsfxWcqk
	/TZyWr8d1as+bd+YhXlg6ENR3A0aI+JJmID3/EUoncr7EWQ9j4YBcKi5ZaEdfmwryCTxR5xUq1J
	tqgHmc4Odwk5SfMVirQZ/SSyAooUL+lCQfyU59hg7Vrbz57eYo3i4N1jqWLu7s7XF9TMvAZSli4
	3msnILz1hG4NBWzG5DWvL72nESS0WiYBeRwrZcJUM2W4U/Wu+T18xwYhigVvcll9jFrQBHF4N/h
	PtfSgjct0C6xTdYK5dCSTmU12mC5WSjj855SjrWDJXh9fcnw+8R0eEAMms6VBctTRlxFkfq4n2l
	hUU4Rf7+oyCdMaPXniS/N7C7ACvyIif+ZEyY4TgFRVphTGF59v2waOKoYRzIBzRGNN2rgKpzF5G
	F6waTqk9aBtN2edJVBv56X+fdS9Qd5fYpEKpd5pzUqobENZyOPLBBdxa91Yu8WUc=
X-Received: by 2002:a17:903:350f:b0:2e9:6333:fbb7 with SMTP id d9443c01a7336-2f42c539183mr34095505ad.51.1796833421999;
        Wed, 09 Dec 2026 08:23:41 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c33472dsm20505155ad.3.2026.12.09.08.23.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:23:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: MGLRU: memory PSI misses swap-ins of repeatedly paged-out
 memory
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 03:17:57 +1100
Message-Id: <179683307705.459353.15076767731974111661.b4-reply@b4>
To: Arijit Desai <arijit.desai@crusoe.ai>
Cc: damon@lists.linux.dev, hannes@cmpxchg.org, 
 Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, ryncsn@gmail.com, 
 sj@kernel.org, yuzhao@google.com
In-Reply-To: <179681450814.135692.1840946302951004101.b4-reply@b4>
References: <CAFb32_CnxpWywxFYmhH5BZqxx1CoYZ9XmJtDWqyyCm5TsN6dUg@mail.gmail.com>
 <179681450814.135692.1840946302951004101.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Stat-Signature: 3ytje1phhcsi4x9acnactayhunyqizod
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4D72F1C0010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796833423-224833
X-HE-Meta: U2FsdGVkX1+TmZZDjVmaI6fLf2WT/640snjxuBHPjfJfNVrPBcTJdmfH+pfJszD5s2Xnp9lLc2Wxu9UHGLBpy8kVaHJu5MwGfX1ZyQ66lIPaFW4Ilp7lv9pfmZsZnmadFzk/Mkosxe3+Dwia4Mh3NhJQgnrRChe3Vtc6E+1rEssQI7EmVRTq+NT/PaeYLiqSyJ00BusNIMHtpzaM583UfDkt8R5gENz6HgSEpeN90OeDnT9MZF506Q+G+QB867ywNi/NNloqBtY0ikLY/n779m4S2VFyz3bsHt1YwPxYR6mLccw84BZ0dHS48XHX+pnSNDb6IkOPGY7yynFQLTogAZTtXXIPAWuqweZi9hsCXQ0JXH3bb1vAZoid+KRSB1Uwvg4qyI2CVd/yti/CLWNuBv97oed0j8OpPQFNZHBKXdZAeQ9vj34iF08p98G8rYWxaPqKnr9TKfHdhv5ll/P6RkCHP3waVIyuxQhg1WhWairfTj7JcoCXYl/BiM0SMP1kjtZaO5tyMbuSJ9x9DlRUdvy6x1LEcgO8foFlfyLLTN4TX65GgHZbaL84WNdj9pIj8SdJY2rm2PZTdqZbHG3CYwnu4fxsSfphoRv1shhnzVuIMKjgBLC1F+BHCtIy11oBJChbZJ/5RgwLr+yajNJub9f44jtR0JHe0oFVQP6dsU/8f+I7MFQs8hi6HALMTZiQq+3seefN/sYRHaGyYMOyPFvc+/d6VG1Qv0e8jXBWzAhA35DYLe8iWcdDX+qFOrdoZz9rUoxrogJTkLDa4BzNYzqIY6aYK1x9OyyQME0mLgJ2Dixi8GKmKVlOS8VrPufw220Z1kWfCeamJlulvSLXDbvxkFtAFNO9rWWBRT4TIHzZQWuWf0NXSQ/Pysq74/SFij3AGLxWG6ZM+sE6BqU1uPAQhUu6aPb6rrZadKq8TjvJm7ReHKGHOoyrt1YXZp8p13u1YuHKdqyJEQtdqMN
 V7lqf/ep
 oPAAB/nx7/bJ7r/H0Aw6nFACuRujM2ZQf/sV9cSVmC94vjmluKoGLiH0eLNe100SGPAmT5PkQgfp0RK5i8QH/qnch63fXkB5eO0Pz/jrtnOv1k9sI7nHL47RaODD0SeSlFIueet5YgaiTUg38WOlIuH9xT1wXf7yMijxowv86T9NzG6E6hmPxcDLIdxzqEjUOy5Kunr9+HFIGWyPOFWSOE+U/wdgmT+KeqPBTh8U45CFi6L620VAkDcRUy8wnvyWpBERe1JfIG8mQj81/Opi3CO9Tts0PkIa+RetKxEFGPUUT5KGk2spfsQbBE7qp8oJjCrcedZhhgDZ0O9SQindSIFUZAU2v3NAJxLyAHY1oE8PC5d6lFtvew+HQ7ktnThBcQj3TMrhvY3mmMaGexRqOu6tJQ/WeEgcq7Xhd2o3WWWCEpSFLpQOEl6iia92vwxXIxEruPTXQU5RvSD0ZYM/L5xxQ64yxkMX1EDs1aocMn1C+rhTUYDKXx3GIdL2R4LRZdOnGl+turrXMX9Ak2rPbBs0xKtNgCYhKGYqWyI2AwySmD5xKke7GFTTYewL5dFXXWcdhcODEkbbB27OVhuT8gYQ4hY+KNs/oo8zoxeTL8rBaAMtNkYFtvCOa9sg3lmCqiHxOr/UvRmwUGJBgK2zXzXqqUIefH0jRK0VrLCqSwxR1eqn++LMcMlBztg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

I looked into this a bit more.

On Wed, 09 Dec 2026 22:08:28 +1100 Aveline Noir wrote:

> That matches current mm-new (fb7215802075), which has the MGLRU-FG v8
> refs rework; PSI still stays at 0 there.

This also happens without DAMON. On mainline and on mm-unstable with
FG v9, repeated MADV_PAGEOUT and process_madvise() on MGLRU leave PSI
at 0 on readback. memory.reclaim doesn't have this problem.

> I've tried a few approaches, but this seems trickier than it looks...

Without a scan between two pageouts, a page read back once and a page
used heavily after readback look the same to the kernel. So I see two
options:

1) Count the next swap-in after one recent refault, like the classic
   LRU does. This also counts some read-once pages.
2) Add a separate access check between the two pageouts.

Which one would you prefer? Looking forward to your thoughts.

Thanks,
Aveline Noir

