Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 048EA606A331
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 01:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pentad.ai header.i=@pentad.ai header.a=rsa-sha256 header.s=google header.b=N5fCUZlH
Received: by kanga.kvack.org (Postfix)
	id E30866B0656; Fri, 18 Dec 2026 20:08:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DDAF76B0658; Fri, 18 Dec 2026 20:08:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC9106B0659; Fri, 18 Dec 2026 20:08:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A088F6B0656
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:08:16 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 18B72C0B3F
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 01:08:16 +0000 (UTC)
X-FDA: 85558946592.08.B8CBDE4
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	by imf30.hostedemail.com (Postfix) with ESMTP id 150FD8000F
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 01:08:13 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=pentad.ai header.s=google header.b=N5fCUZlH;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=none (imf30.hostedemail.com: domain of k@pentad.ai has no SPF policy when checking 209.85.167.179) smtp.mailfrom=k@pentad.ai;
	dmarc=none
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797642494;
	b=AYLq2PpzFyBJFFe1po/CnMecMVB0r43sV5e9ilEChYADXuh0AG44dMt5m3xgeWU8NGKAMq
	DPzG5zSg4ClQSY7ez5L2/IZb4ykEVhEC/wKR5sakrDn3mXSEWrriNlJEmLv2m6YQsvuDi4
	g0I+j4MmycSEOgsc4p2tUXwdjMcNAXg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797642494;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yzKyPTNbihrUaZjZrsl2iqwdQj/+P1LIZD/kFEG3U+M=;
	b=YqpnYn9q0fpAZhyDL8+Ogj7MLKQziRnDXvUd9OrbQxRmtZXlz31+iN28gvhEofhgr4jneO
	ZLK2aI87c5hKRt1tGmtbp9VocRF5/U0tWvCMge/NwxOzjLZCf5BDQ2LmEEo9KpOkdi4DNK
	PLDecZFz9fWSGutQecysN6IQnwMa+k0=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=pentad.ai header.s=google header.b=N5fCUZlH;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=none (imf30.hostedemail.com: domain of k@pentad.ai has no SPF policy when checking 209.85.167.179) smtp.mailfrom=k@pentad.ai;
	dmarc=none
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-4b28d7c729fso1541938b6e.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:08:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797642493; cv=none;
        d=google.com; s=arc-20260327;
        b=jKjDuInPrtyLIddqLC8De3CvRPwr/xis1dMRQa9mwOOkyuHsEjCiyvQ+lL6SG1KkmL
         Bfd8noznuCfYQbGIBNDP2ItRGY/FhSiC6HMElSJ6OORFIMuG0/bi0pWB7Gh9tPphwOTG
         1srDh0Su9BZDelI4HcW57L5R98t9GeXCvSW+X2LaeycmExwDy9JlgJMu4Z7DgOsC1yAy
         P4KPquCFiZr1zeyxe61NY/QcGUB0J8YLhGQBj9Ouc8rADCt9cyRCITRScnbNdJCPJ1D6
         lG0DvOinX7twUi1iByXvtitspPQ0eMJWb5JlE/JqjMQbjzl7QIIr7LLY9Kz0jGV2u2q4
         RV1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yzKyPTNbihrUaZjZrsl2iqwdQj/+P1LIZD/kFEG3U+M=;
        fh=U6x/xKPIWbr2ogsNRq38b63+NSzE8VCxBuM7MRUKSF0=;
        b=LZ6PcLyKd9ApmbxEWnowBdgOBpBQI74/wObas4H/dfTDtAdeK6u9z8PayTFcz5+i4N
         +ohKsEF53OJS2n8o6DBmbBqBbjKrYSw6oiYrFfWvjXivhL7vOh38k1+2YfIK6+vVmJux
         5bcmPlcmznILTLB2W6XC4faGS+4ISoGb8QOXOwbAQNRScsTwdVgdEAGF90egU1uxomNz
         yfddQAuK8FmzVgxOyA1kM2yeuv8RD1FU3Z3HmtWGmauHjDvaabRkA1ainVQxElMJ5qvA
         b3wJtMSUTyawvlDexQUJIT2X42zU/d0LO0hFCvszuZzW/fzFytPFUKuCa0jj8wNxB5tW
         2csA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pentad.ai; s=google; t=1797642493; x=1798247293; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yzKyPTNbihrUaZjZrsl2iqwdQj/+P1LIZD/kFEG3U+M=;
        b=N5fCUZlHWHDE5ugXJA00Shbphy44ElilVIlSgVzf4eOqrhO+vZo6+WuozqAeoNYHzt
         DHpfkuXuxtQapcItDqhjTH7hkMXd/+b5UfaiRXnw9IJgWBzw1LKP2gIvku+1v1ESwGMR
         2DBKk2yiwXL37rytTKGcXXTu3sIZkGIuIy6ePKl0CzAeFLBZa7aiBrLEzh5WjmO/sr5V
         ezMiTE77cG84k+7hLHTje4RZUVgHl7/0b7Yzi72UX7XWxMSHs6uPYBnA6HQh62t1A6ma
         soCmmbJrAj+ysIVUxVIpcEB0RyjA8E0ApR4eEDzAuHVEpsSzure+qQbL6ZWF6TxrPjL3
         M08g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642493; x=1798247293;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yzKyPTNbihrUaZjZrsl2iqwdQj/+P1LIZD/kFEG3U+M=;
        b=B4NN5HGqJDxda2ZPAGlEI++oF0+oZPrpAtejtEdsrzceNpRZeuNm4AnzerCir2tRgm
         b852LiETDzudks7s1lXz/wBPuVj/XjHTAH4EipfXwhg4DfeCXv7lpmLnjxzkQ4AoT6iM
         L7vPuUDrM61M4+ISx+JADWWzANydHsTHOqxiYwAH+u0rd/FaANXfFBJi5yHsYZzqwTr1
         MQ1rOjEryAzt0Lxm3CWsmLPuUplv/YhPXEClNbRysz1Px7CfFa8MICXzzxNTkcUMO8EY
         J1arlacN+yPaTMw7Cdqo2TLsJMHkv+3mxbVr9Y+dUk9bPngXoF50bHtWsNDQVda+sWoo
         9FNA==
X-Forwarded-Encrypted: i=1; AL+hErFOS3NpJcMziP5GcUe4n7i6MoqgELg2DV2q1Tx+MYsjtl94Zax3HxzL7M1TaqktLTIZmEMajbbsyQ==@kvack.org
X-Gm-Message-State: AB4q+uFQ/41WXno1s7k/8Z81TF3BJNepRwP0C6mf067Y3ubkvOvv8CVI
	qCYX9ILzajRvQM6lBFHi8uN1mlbQVyvTMnVHRbytFHu1ELd1hobZQVgBWvbe/iVRSYiA6fVogj6
	1fz9FKX4ylqJhZObffxZL6kiGmEpx2hObnItDlclBXHo=
X-Gm-Gg: AZFdTZe2ieBft8aJSXHqr8+tqKlvlr434a/BD019OO7PiejuT5/xTSnRGhkUcDqbqic
	2bcexPpGK0K5/V2j30aXtpLRewzn2qwdAw5mj/rqSiWM+zxy1U6u6gF0Pf3/VQRMQ0PTl69vLxT
	m7A3iHZ6E3e0XxbeGSle1WWjxALejwAM21K3SWwbslDUdyudKsMGOmyRr9GUu8vhomdUpZDcZin
	M+EBd6s+Mi69EnfFKDmYGeDLCN1f2ZNmtDYUDa1JnIMVhtvhW9KxVnlngmVi+DucEpOSKpQ1FFV
	b6Bxfh2rGRx+9COdLafIEETYhEVb9/AP68/esCPG1U9YjK79QK4wiSkGiSZ2GtgoqiwHYcVYN2q
	htjkx30q0aiEaxeB2D8Nsd2J1qYEPFcRqIZaGxFTQMpXzz7Cv1Os+QQTh+wM=
X-Received: by 2002:a05:6808:bd1:b0:4e7:851c:23f5 with SMTP id
 5614622812f47-58542c07c73mr318605b6e.59.1797642492974; Fri, 18 Dec 2026
 17:08:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218220842.97513-1-vdubeyko@coreweave.com> <ayWy1VwicI2CWpl_@linux.dev>
In-Reply-To: <ayWy1VwicI2CWpl_@linux.dev>
From: Kendall Clark <k@pentad.ai>
Date: Fri, 18 Dec 2026 20:08:01 -0500
X-Gm-Features: Aa3M54pHw-PyWcxttHtAyWCl8KMdf_dfJsi7NKMDxLG7A7pacsbL3HMTT0Rsmws
Message-ID: <CANR4QdvKWFm3EfhSGuZb5guXqncqNm7gjUu0qnMs9A5VG-FO2w@mail.gmail.com>
Subject: Re: [PATCH] mm/page-writeback: flush memcg stats before throttling on them
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Viacheslav Dubeyko <vdubeyko@coreweave.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	slava@dubeyko.com, sdimitropoulos@coreweave.com, bly@coreweave.com, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: 150FD8000F
X-Rspamd-Server: rspam03
X-Stat-Signature: hnuusardjt1wjpb39bpdxk8i7ghk9kct
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797642493-115940
X-HE-Meta: U2FsdGVkX1+T4gXjpU2G3EP8PNRzwAiOkwyACIlFUwgEv08DdfOS9aXcjKoYGQcwcirYDPSEnqD7mYiu5nGs9ZSKpisq6uqeR7e/fogwxChO2jZxyuuj+whFPbxXW8j3VOtk9bj43bOScszPUWOb9c81XIQ2YKhL4YYqzDSeY2FbS0tXrhdUr82V4yJmX6u4VzsD7IjPjH8T66cKz0/Vtx+FIbrK20qHljMPKVHT1dk/JLhygwCVLGxkVi3QgtF7NDqdLYBuWObrJ+Rmtjrox1WXxx++PMhzMJZgTDc1TU5mkERPFM3pQ7EdB1ghQebAyBz/TUFr90z5zy1WWfd0v4flsfG9ILf9//OCXKyijNryEhaEc855nFjQQhzYIoJLmtm1hdi33GVSIcXhLx2B+oPR9vIO+fEL8NHv0i400YDXk7bau43IQNmgh+fmSxxsyMpW+bKWotA7578t8IrjRV2dDIAjij2sENFnkoW6GmEYU2MO3smV+q5ayVKSeD5xUIaUT3uAbam5Xgw5ThtXAsURh94Q+Klgz/dKQos74Tk2PaA0ouQgwoknfTFBZ9MyfzOxxv8sqPjjI0LQjFbk0Mvz2neF9TJFXonTd9pSUa5wOky7qbMXNuM7YU0rbvZknSWV8yLKUS8giYE5ZGGt7COKMIuu+YLbj/vKsH1GQ/7DnCDen286H3gwjE77RfBgqwwvYZujibXl5TP7bAt1G4KSsK7NsEKMqGmnXmVynEvE8jKbPRPvtT2l01BiG658xfV8aYMUraGiIR+04vM6aXOf+2mpUAQ3rB7p2PPb+nX8WYBI6MEdmbuDaPIrGuuCuN9UZymPRLJAz37JF96o5WVIdtRWSDi3dPhqjj0asBSecWXMkQOjwiFvE9sZBmodEWf1Zzx8QdPTgzQeppKyunWzrxEJv3fY6bwojZVtxPia8utCor7Og3DINtys8xMacy0B3LB8lr6vwTF8xUS
 TG97BwKu
 XSklmapAiUFsvVDghzGjV1gX4c2vpzQ9/EoxtiLcRLswz3xWE9c5+Sr/ugPyZL54y2ZwER1UyqGSMpaEpDJX9jSTFz2+e5VEA0etm0oKrg6sqauv3vyxwUqYUcW7p9UO4YwdlTFdTcip23ljdFJyzsSLeGm2tLpUnOxrxNSo72X/ekhITHgANFGlTI7dMg6QACAdazKn7C+6ayy/KMQh8FjTGMMHhIUVI6onPO2rtsFn5KoI5aeZqnuwbvO8Nm3HGxjbCam6cSRgg/GIYNoZkfwxZmKyUzOA2d6IbpFWCjuu37ACL9rsqZjeBXUmxH0pvNsRpyQHX73lyZWA7Ig68zWg2FZZ18rinDNV32XKwaaZtrWAZhyYG4BXkpg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  On Dec 18, 2026, Shakeel Butt wrote:
  > Kendall, can you please test this patch.

  Tested on db76e4b3b62c (v7.4-rc7) with the patch applied as posted,
  against stock and against a revert of d9b3ce8769e3. All runs are KVM
  guests (32 vCPU, 6 GiB) on one shared x86_64 host. Arms were rotated
  in blocks, and each comparison below is paired within a block.

  1. Reproducer for the original stall (fdatasync, then a small append
     in a memcg near its dirty limit, peer cgroup dirtying 0/24/96 MiB):

                       stock      patch     revert
     worst append    1659 ms    31.9 ms    30.1 ms
     median append   1087 ms     5.2 ms     2.3 ms
     zero-rate sleeps   2114          0          0

     (Appends after periodic stats flushing only; 7 per kernel per
     boot, 2 boots for the patch.) The stall is gone. With the patch,
     the 24 MiB peer case takes 26-32 ms in every boot, against about
     2 ms on the revert, with no zero-rate sleep. That looks like real
     throttling on fresh stats, as the commit message describes, but I
     have not confirmed it.

  2. Four PostgreSQL servers in one memcg, each driven by sysbench
     oltp_write_only (4 threads), with 4/16 MiB dirty limits
     ("pressure") and at default limits. Median of 6 paired blocks,
     change vs stock; p99 is the worst of the four servers:

                            patch     revert
     pressure TPS          -0.4%     -51.3%   (revert slower in 6/6)
     pressure worst p99   -46.7%     +42.1%
     default TPS           -2.2%      -4.8%

     Under pressure the patch's TPS is level with stock within block
     noise (+-15%), and its tail latency is lower in all 6 blocks. With
     tracepoints in balance_dirty_pages, median per run:

                       stock      patch     revert
     zero-rate sleeps  25107       2184      57236
     stats flushes        10       2216     242878

     So the gain comes from far fewer zero-rate sleeps at the cost of
     about 2k flushes, while the revert flushes 100x more and still
     sleeps more than stock.

  3. Our own workload (a storage engine doing bulk durable loads in a
     16 GiB memcg with 64/256 MiB dirty limits, and a scheduled reader
     alongside), 9 paired loads: load time -5.4% vs stock (7/9 faster).
     Reader tail latency is inconclusive. It is dominated by CPU
     scheduling delay on all three kernels (reader service time is
     0.7 ms everywhere; no arm showed a stall longer than 400 ms), and
     the paired p99 ratios scatter on both sides of 1. The host was
     busy during this run; I will repeat it on a quiet host with
     balance_dirty_pages tracing.

  I did not test the always-flush variant, and I have no bare-metal or
  large NUMA results.

  Tested-by: Kendall Clark <k@pentad.ai>

  Kendall

