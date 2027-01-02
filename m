Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 734F5606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 02:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Rl/UWIdd
Received: by kanga.kvack.org (Postfix)
	id DCFCE6B05B1; Fri,  1 Jan 2027 21:25:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA7066B05B2; Fri,  1 Jan 2027 21:25:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CBCF46B05B3; Fri,  1 Jan 2027 21:25:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A93EC6B05B1
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 21:25:00 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 348A7A03FD
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 02:25:00 +0000 (UTC)
X-FDA: 85609943160.09.955AFD2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	by imf14.hostedemail.com (Postfix) with ESMTP id 793B8100002
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 02:24:57 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="Rl/UWIdd";
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf14.hostedemail.com: domain of xialonglong2025@163.com designates 117.135.210.4 as permitted sender) smtp.mailfrom=xialonglong2025@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798856698;
	b=H7OohMznuUZVwyKffmy6rwQ+4iwh/FDHD/8vBvA82BLa1Qua15EvHFMGtIywxtIT+HNr00
	RXiCGRiyEZQ/kY4j58mH7mSjIQw74l9V8H8EkZZ++2F8vfVmWkNlax5wRorzDWD/n2Z9bh
	Wh3Q1DxDczMawueEJQZbeDf4x5LgSlU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798856698;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=5BQm5Xc1T82AzFBcuWJpIzyz60VU4n/qNV80bDJuh1U=;
	b=iCZoL9/zsxpulSKw5Vi2DNSSB9OEHBO51DalckoF7XC9RLtJjFhupotOPIQuao3Y1gmz2+
	/lhEjV7tDJW1FID2qG0nU8HJzClNEsn7A34mp2MAwlDwrjBDux9Cb9J1q4/uZbmaHrSiuJ
	dUvh6qLc463KH8B9z/Yu1mPmuoQvgLk=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="Rl/UWIdd";
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf14.hostedemail.com: domain of xialonglong2025@163.com designates 117.135.210.4 as permitted sender) smtp.mailfrom=xialonglong2025@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5B
	Qm5Xc1T82AzFBcuWJpIzyz60VU4n/qNV80bDJuh1U=; b=Rl/UWIddR9GGLw5kAO
	qLP7rgDP7OVJKZhCEAOZh4Av9hQUau3VaWpLsMpon0Hc5DYnl/WusDF3ztSAuCZc
	2Lfz8cVNLi93VSorA92uEKZ0kjynldF4R1TWIVKpzSH0MOacKz9RQ4xJP7H7xXo2
	XchBaeTT/z3uBa5sP/4uUeKuw=
Received: from XLL-9950X.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBXXZbSXzhrda_TRw--.50354S2;
	Sat, 02 Jan 2027 10:24:19 +0800 (CST)
From: Longlong Xia <xialonglong2025@163.com>
To: Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org
Subject: [PATCH 0/2] zram: reduce post-processing overhead
Date: Sat,  2 Jan 2027 10:24:12 +0800
Message-ID: <20270102022414.1936603-1-xialonglong2025@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBXXZbSXzhrda_TRw--.50354S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF18Zr4DtF17Gr1xWr1DGFg_yoW8GFyDpF
	W3Gry3Crs7X34xJws3AayvgFy5JrW8AF15JF12vryxCas5Z34IqFWjgF1ktrWUJr1fWa9x
	uw4qqr95Kr1jqaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UPHUkUUUUU=
X-CM-SenderInfo: x0ldz0pqjo00rjsqjki6rwjhhfrp/xtbC3BP07Ws4X9NiPwAA3U
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: e6wxbpbmfj6ah45ad1xhfzon8bsf85zm
X-Rspamd-Queue-Id: 793B8100002
X-HE-Tag: 1798856697-609969
X-HE-Meta: U2FsdGVkX1/AgoT0k5ZXAIwzonYjh5Lrw4VNW2ve4dGDQ/gHicSO1sL5DIhx3LPY9weHJ4+Z3gsuVZMXvytm8JSLyI5gdIQ2tpYyzCNB+2lNGr3mr82pQpzPArF6PmMaLZqHQGslVqKdX//ClNEj9pxzaSHqneS7K25y7IiYCaqn153K6Yy1IrRYj4kvci7mwVBf6NTuAlim/WypXHYFCRKRJYPh7wmiTOrSCg/1zNaIfGI/06re/kSDeRA6ewSdizahMhNcW1vKKn0WHCiM2VKAFgbkjvEvR5iP+GpGmtalcZbuHc0cNsGrOLcxVjz3UhPnF02dxtaw2YPdMopXcSNKI+Ffs9HCWJc+5CTtMiSYQQWji3vAvj9pDEM5TybaKPk8rwO4egzUoUO5OuX3fNuYOZWxuB7uqHffo3+2jTjT87g4mDeRFj+aZ+2qq9RnHZjoTtZ7SD1RNpJdGRpIFa85UKYG8s/nXvftAXVbnfIFlG2OakxTkR9558TGRu1tYX09sF8s5dmEap/YCVQHBzArxNyGuGzrjDyIosEqlXgvumId92eKPJXfkikZudZAhIqUuoxUPmc3uJD6b7z4STKweAL/RKGM0cvB61te9vgs/UT+KcWqoyHzJeolJsQJLjhuG6t1zjISpj/D7fY1c8PaJ6ioQ7YJE3SVURanCbWn3qLjAz8E+NN93iarTpbeAbEc8Zut/omQZfRnsA1+460ZghpZfTgY5aoQhYukzynOxWvDSrYMyzto2JTVhJyfyCtg65cNefqOnKv2A1gNOa3dVTYVuLPrEkqHB8tOWWXOLZlMmYPQIWz85i5oNkZ7teXBhuv8qc0qWO/2uASu9STX+xv3Q5vATVuXdZJiy24M0h0aGq2GqSGi2Rkb0LGHMeEr/M48Vw8SKzFhy+BJJbptTw5WAeBDA9FJfqkEdaWDfGmY5pX6m/lRDoFptlxmX2JVPHQ5xTAsBN/uqDt
 zc0P6rIT
 z/hrZN3EelMBwvoTPJd4L7WcCo856WMc/Clltu5hQwCdKXtjRYsD9RF154HYofhwVuGseWYFWY8G1brLdmasMa6BHyjE6vaRGu1coR0G2ZAAXU1S3OX4nm3uH6e8sb5T4gTFAG1/YVLeS3RTcncZ/MPIAVhQ82YVinW5lhic8yLRYoFX/Vd4ubg6nKb7ZO1NGrqbVw0uT3izE5YBGDDnAkl5KNIHwt6bVIDTPTTaJgpcABCTdyW9aIQwzNJN7CbKw+vkm5ZM8qffX3tNLBxh8bITwkIqpPDms9p8xyBt4qD8qAjmWssPEpPkNx6Dmq6wbxeN+0LoJmK6oPqQDzYmrgmrNaMaS+zx7ONGX9EltFEtjW4k9J1lYn64GwypGjDhIl1/Py8v2Pw9J6h6Z/cNvv3bVSibkB4czFYSRGmrs/xvjvvbfuUmzNL9UbN9tY3mnDXRJMsjYrIL8zd9taKWi9nf+IFpwtDM7IrFwLnkS42+l3pPFV30m+R1huIYd4DGRqnWMWaqkiQVM5lw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Skip objects below the recompression threshold before allocating
candidate nodes.  Keep a bucket cursor so recompression and writeback
scan each empty bucket only once per operation.

Native tests compared v7.4-22496-gf69035c81d74 with and without this
series.  Each page had a pseudorandom prefix (xorshift32, seed 42)
followed by zeros.  Short and Long count pages with prefixes of
512-1792 and 2048-3400 bytes, respectively.

After lzo-rle compression, repeated zstd passes mostly measure the
cost of rescanning idle pages.  Each writeback used fresh idle pages
and a loop device.  The table shows median caller CPU time in ms for
passes 2-11 (20 samples per result, 30 for the arm64 baseline).

  System     Operation   Threshold (B)  Short   Long   Base  Patched
  x86_64 4K  recompress          2048  100000  20000   25.9     14.8
             recompress             0  100000  20000   14.4     14.4
             writeback              -   60000      0   83.8     82.4
  arm64 64K  recompress          2048   60000   5000   98.1      3.3
             recompress             0   60000   5000    3.7      3.7
             writeback              -   20000      0  217.9    185.4

With 64K pages, median writeback wall time went from 549.0 to 542.8 ms.

zram selftests and readback checks passed.

Longlong Xia (2):
  zram: filter small recompression candidates
  zram: scan post-processing buckets once

 drivers/block/zram/zram_drv.c | 30 ++++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.43.0


