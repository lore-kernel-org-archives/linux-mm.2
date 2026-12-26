Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9031C606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 04:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FM8JGY0A
Received: by kanga.kvack.org (Postfix)
	id 17B906B00EF; Fri, 25 Dec 2026 23:28:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 12EB16B05B0; Fri, 25 Dec 2026 23:28:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 01B2B6B05B2; Fri, 25 Dec 2026 23:28:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D31A06B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 23:28:38 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 353A11401F1
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 04:28:38 +0000 (UTC)
X-FDA: 85584853116.30.0CE36C2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	by imf03.hostedemail.com (Postfix) with ESMTP id D286220005
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 04:28:34 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=FM8JGY0A;
	spf=pass (imf03.hostedemail.com: domain of chizhiling@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=chizhiling@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798259316;
	b=7fAwEwiGJ0IBhr69w6rh9PjKWXWVrWF7lhnIM/3BSS63+qKNauXsIQV81pMlKe10v+W8vP
	2Hle9tWkA9wWK6vQxdLBTdSXGSos5vedSn75vrcMkx6kWp+epMsQ5vugaxCWSgDo77nkYp
	wm6iCvBgqJUEfkYAM5eaTDrtRLCVFrw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798259316;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=3cJkiTnHERSbWVp/CViYXJh89QBx9OtfV7iSX5j6JPM=;
	b=tTr2K3OBCvXdGnwS7eTamvxCPJNrRnbTrot1W6EBVDUBJaMgTyP6C2anFhQGjpKjdU3z1u
	pk3t+lpbM7L256VvwgCGHVLlkR6qtfFmTCoBIckfYYu8siwy3MMDtYthBSi0rIK5mD7cQS
	KdPGSRfaz529QFiqKqeCpAM1oflcu0I=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=FM8JGY0A;
	spf=pass (imf03.hostedemail.com: domain of chizhiling@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=chizhiling@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=3c
	JkiTnHERSbWVp/CViYXJh89QBx9OtfV7iSX5j6JPM=; b=FM8JGY0ApZKdD1DH68
	Yo/JiFAlCkaU9tI8FBu+G83leg9rltcXJuKdUmdK33pVrMn8q7Lo4lokdVp8gWQH
	1Kmv0YekCVrdilOEaXUmpQMp5HSeZGzcAVI8Old9ZsF8X82GaKGdvJQm+AauiyAa
	p1QnnpForNcjoTCmSVo9i3BCg=
Received: from czl-pc (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDHH0NFQi9rcjW2OA--.22350S2;
	Sat, 26 Dec 2026 12:27:50 +0800 (CST)
From: Chi Zhiling <chizhiling@163.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Chi Zhiling <chizhiling@kylinos.cn>
Subject: [RFC PATCH v1 0/2] mm/readahead: use large folios for initial windows
Date: Sat, 26 Dec 2026 12:27:41 +0800
Message-ID: <20261226042743.1976694-1-chizhiling@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgDHH0NFQi9rcjW2OA--.22350S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr1fZw1UtF1Uury5Zw15twb_yoW8ZryUpr
	WfWFn8Kr4xA3yru3s3Jw4xZF1fC3yrJFW5JF97G345C3Z8GF4FvF98Jw15ZayUGw47Aa1j
	qw15u3429F1DCFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jjPfdUUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC+AdI5WsvQkfiIQAA3Q
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D286220005
X-Stat-Signature: 4n1godbwodat6kwg8too997bxwny5hhd
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798259314-23334
X-HE-Meta: U2FsdGVkX18TIwoXiNZo8LtDdxZ6YtPQ3pb5aHVq9c8YiTRZ2LIYz56SnQ07KzTVdO/3HFNgiD/1QNoRiaIvO405+S0LJUAR4mLaC9KLS1LS/1UxhDyxozKf/AhMc2zt/StIweVPNRmrN6tENG15qJdAAWd/iC0J+kUoz9RBf6NIeDvWD24P1nw1uY2XL16DpwGmfHqh7YXsdScP1+ztjkqLYcz45HAhLvLP9D+pkZkdxjnUQW8HOXEizYHyQKHnonEB3sFh6vtaXHtyjtuT9t4XVrkx4ze1oB+rcq3TwtL3e9GjH44ClcoA4prRMwJKJ/5D8lq/fCWCW5q+6ZZLeebnSOwgasc66cQrG++h37KovheSOUsjMjOv9JmKaMVFet8AIfgCbmVOz4zZbMT3vowyBQjfWHoK2rUn+p0kVS3apvf8BA4zwttIemdslZ8jqm8ea2jX5AyaCB8zo01gxOj1TT1in0yQx1EHtNdIsFxi13ZjedQswEFB+E/rwyUQbG1slJNwtbPzff8xovwl+WAH/B7mfFpKtbncEiZJGHBSH5/7mCCYRIiviiL29hD2Y/MVzpW4sl2EwLIQZc6jUlf/JNfrG1+5RgcPDDu8wbFPzWXc+C0GpVwWxPnj9c5Ows+Xq6lYlbsx86SNz5ZmiL3aR08bRTYXl3WuIGqyBt6SeQ1wWOXxA2KFMaEHt69kmxhIgfHGrC9Uiq+jR7T6NgQ9lPoHLBCPtYMMF9BrbrycGjBKsHjam4qQWq9afzJeDxg2akLobCbDdVLPj1uLHyiwneL9Y/K9+Pj70zaq+1HS2jt5+DEZUeX4Xg1F7IhwfCX9YIldh+PQRVWZS4ygoDyWxKlY3n56US4oLmxhorlXkl7hARKuZ0wc4tKAdcKZrnwiqobGcEwYDn+3OSeQaSCFFTK7gkdaHq1+f1jL/TCjVH7FoffBxseOZW2OOPz8SwTkOwtipNxdxYvWoW3
 I5d4R5TL
 BengD0wOuITikLVCP3hRBDZaLgAUajZncZpgrmqioQUSyTXS0ns+9VYu9RhHFLVZRJqBXVRfWqtxWG8mVbWx+jALu1AUcJxyimU4NIYt2BuxwWnJGlzW7ZGveRhuqY4eJyk8009B42iUbIE/nBECVPoU5A3ceg/zrQN77LU70hHQLOB2Py9aE8e+THPr7WxddVkE6vu8O8H+6cMMTkWKKR6EfvBUSoiPhinsSk8NVTRR+BtATzLMOnN9F3y8iItzq+Uw5tk9H6S2qsAoPHiy2/qjzyp2zJSOys1XYhmA2mLGiCM2ypi864yu7iiv566Jg2GJgTsSxCjlPNmaUKOcTnYkXOm65CaNUCaKK7kTir/0HNAqDb9rHIEuT8aoMq+zZd6upOTVZhjGktOj0mkfWpNSpfYN6od0s6Jw6HjmXo1gzf+1P+vVdmvdHyjc85Dh5C+rJR6gKTROQ4l8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chi Zhiling <chizhiling@kylinos.cn>

Hi all,

This issue occurs because, during sequential file reads, reading 4 KB at a
time is more likely to result in large folios being formed in the page
cache than reading 1 MB at a time.  This is because the order of cached
folios depends only on the number of readahead triggers, not on the size
of each read.  Therefore, this patch improves read performance by
explicitly using large folios for large read operations, with particularly
noticeable gains on SSDs.

Generated by LLM:

Synchronous readahead currently forces order-0 folios even when a large
buffered read provides a useful size hint.  This series passes that hint
to the initial readahead window, while retaining the existing order-0
behaviour for the other page_cache_sync_ra() callers and avoiding costly
allocations before asynchronous readahead confirms sequential access.

The first patch keeps the asynchronous readahead marker at a folio
boundary.  This prevents a marked large folio from also covering pages
before the first asynchronous page and triggering the next window early.

A cold 4 MiB file was read with one read() call per sample on ext4, using
three runs of 1001 samples on one vCPU of an 8-vCPU, 2 GiB QEMU/KVM guest.
Both kernels used identical non-debug configurations and read_ahead_kb was
8192.  Each value is the median of the three per-run p50 values:

  Metric       Base              Series           Change
  Latency      2040.46 us        1733.45 us       -15.0%
  Throughput   1960.3 MiB/s      2307.5 MiB/s     +17.7%
  CPU time      761.84 us         493.66 us       -35.2%
  Folio count  1024              128              -87.5%

The base kernel used 1024 order-0 folios, while the series used 128
order-3 folios.

Chi Zhiling (2):
  mm/readahead: keep async readahead marker out of preceding folio
  mm/readahead: use large folios for initial readahead windows

 mm/filemap.c   |  3 ++-
 mm/internal.h  |  2 ++
 mm/readahead.c | 24 +++++++++++++++++++-----
 3 files changed, 23 insertions(+), 6 deletions(-)

-- 
2.53.0


