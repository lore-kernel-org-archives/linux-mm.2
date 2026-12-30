Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4635B606A684
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 05:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KuwHJ/24
Received: by kanga.kvack.org (Postfix)
	id 3A1DB6B05B0; Wed, 30 Dec 2026 00:26:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 352626B05B1; Wed, 30 Dec 2026 00:26:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 26A0B6B05B2; Wed, 30 Dec 2026 00:26:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id F37BD6B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 00:26:14 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0D95BC0B46
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:26:12 +0000 (UTC)
X-FDA: 85599513384.20.BDCB95E
Received: from out-72.mta0.migadu.com (out-72.mta0.migadu.com [91.218.175.72])
	by imf18.hostedemail.com (Postfix) with ESMTP id CA7FF1C0003
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:26:09 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="KuwHJ/24";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.72 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798608370;
	b=QfxpcyQy9KQ2TeJ6psXe3gIkHjNlwF1LgQxqIlW7K/+X26iXQDrMW24thsKe/siLlfx2ru
	msRTX/PH9c3rbZrGA78ELWuPkIcWnx0ANQwpziRmRLGqn7bDNXicX7nZ+/z5mClX92NV+y
	Bx5RemClzLcJjeCkUtLkxw0E55ZQ1I0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798608370;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=udmXvE/V+HE5sACYhla53bk/chGplBALfJQ+92Pz0NI=;
	b=60Y/bfu0KilGBJVyZVI+8Oe49tY3ch9CBaynzoEYUZeAXbrtilVI156AWnF6Un5XjjDKen
	WUxzfSs9dWPBW5OtY4tZHSIg2SDV7cKHxTEzcrzOaDkwzldzyGLGCiE/UratJEeI8KU51p
	nEwwNxInERySdnDHYKn/WMH7r1gZHFo=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="KuwHJ/24";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of qiliang.yuan@linux.dev designates 91.218.175.72 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=kwZ9Lcmk/o6Heoz74h1ZI0rAYIjwS/ubczStDL111iw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798608367; v=1; x=1799213167;
 b=KuwHJ/24LJnKLRLToZXQHrgML4/xd57i0TVdFmdD7zH/dfhBRF8efbhAMMmryI0vNZhXAaNV
 4nPILiWkZFx0sFnDSwhpUPtLeuC/9MFhSmJUuR4GfFRQzcgNJyYmGhUcDONFj+3GOPpppqKLpoB
 ys5dlZt47E2H6ApfUqoxcvuc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id a158fac32dd163a3;
	Wed, 30 Dec 2026 05:26:07 +0000
X-Mizu-Trace-ID: a158fac32dd163a3
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Vishal Moola <vishal.moola@gmail.com>,
	fujunjie <fujunjie1@qq.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] mm/filemap: read ahead for mmap readers that move backwards
Date: Wed, 30 Dec 2026 13:25:56 +0800
Message-Id: <20261230052556.1678861-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261229203033.4d4cfd810bffaa77d05ee4ee@linux-foundation.org>
References: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev> <20261229203033.4d4cfd810bffaa77d05ee4ee@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8mxncqb7qanrip8k4mfotcbhded6zwyi
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: CA7FF1C0003
X-Rspamd-Server: rspam07
X-HE-Tag: 1798608369-562921
X-HE-Meta: U2FsdGVkX1/HX/Bj+GVq6AE9knjUSeF4dG0E6v9PeS8hs7pPl9nsTebMbPOy68gXPFhUQGMDZUb3jUt1wBpJlxgCN8PvAG3qWUeYt/7qeMfITW77+w04h3ozdiGUmaM8Ug4Sgblg3xhO/90KQTIEVcZzk0TpatUE9wTNFhxxTB2PMClol/UF9W4MqXiajLHimtrrAcDOjOBe9x9t07En4Q8czthtmi4eDR9++zn4Xn7StxUaXxsgQGG+96+fBDwF2JwVcYOllaaZPVyLi/A9zcjwIA41m1Fs5IPYGguwyEzCIC0gEfyz5tjCK2i4n+nxA+4YcF2POGw7QgvPoz359mr8V4HqzK1yfPbxyoliCmJy9h+TumrLCCRaDjjfA+BXzoxaWCkaNyJbKp6KSf6IilUdeFx4I/Leh0bt1REdi1TJ1pknYZ7XxV60NujQjPx51JjkeXl7PUs1B5By9wboRlycdsXRFz5DGN+mudEwnVVcZ8QjpZ9Spo4jBI7ko/uzyM/ilyLC2Eu0OeJO3Aun/EeYAcmw5aNopvxr/DhmgR4O7xD4s2VsUK7ljZiPOKaSxVWo3Cbu/6Qv4J2sWabkRjhTck3ZPuHBD7dBA7ys73mmRK7a2fb4EMBVvm79Z3tshb+Pa+KmJ2FPln9faWzVrEyoNP5O6KHXR5MpocM39FexXYTlzuwqtPt3PnIONzblhAlZ7kfA2biLEvrT2jsICTpO1gwx7JVFHthWpt9QcqjzwVv+8N3FYr/mq3aCsnZiYdjxkSCyyoVClwFuQkBAe0q5ZKjdJW+jyq6Rr3QYslWzb8W4E8S/JCMQIbXcElyxMjDhDiF7/3yFUIxPJYL/2p4p6sD9FFw7Mm0MjDq7E4OdoEtVDPothHWriYT3+ih93jXTIIOpCDxZgFxrwq4yd8vfhXn1DA/wt+tqQxVEkaFRglWt44v58TfBZfSJoY83xWxvyuufrbyHcSRMa/5
 oVnqCw8a
 vGMIhvwHLayYfmaF9CdYDUcZDC9MgvnquzjIfTEfna9vCqwOjc8UBa0kionOd518ZHwAhSOpRzh6PLZ/t3K8R/mjT6olZg2MlJQaBzXdrW7lqsNZ47uHSx71g9+Ox+FhHMQM8vbic7k1b1Bcis8AfZRGhY7+U1lDxUPeLPtpaOnYgJgV5suOGNbyX324bda1L+IKmYcGrN6YuhaOHWRJQqzDANZAjLCCobd+ucpYVXpbFEZI1yH6LPI6AKtJS/KqxmOOWHKbSLSgqQenlped31mmU5V4P/zTLXdEbX2qfNjaBoz0F3g5jeIG92eWtctPaY4qRck/+xZ0/BzKBNjz37SPB9jZss8p4a6loNxoE+gNdv+eQ45072uopc/A+ys7HMH+ezCBDflBn6Yec6bdHKx4CP/gUO9T3SR/YFUkCrb5O0v/Af53HyOqBuDCMMDUJw4NQcw3Cge9AlHM1bOA4cm5hsaJ9rSWM/pdCbEnDSF+HaS8YpSnMu5MJ2NgMvMkqMSlyEgnWTQbCltGpW4Hayk8YHcvxNGl8I3r5PiFyst9gaPs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 20:30:33 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> Great, thanks, let me throw this into the testing grinder.

Thanks. One correction first: the cover letter says that patch 1 fixes the
regression, and that is too much. It fixes only part of it.

Walks that go backwards without touching the last page of each folio first
are still slow, as the cover letter says. Today I found that 0b9c0aeba938
slowed those down too. Seconds to read a cold 2 GiB file backwards with
MADV_HUGEPAGE; "parent" is the parent of 0b9c0aeba938, "change" is v3
against parent, the chunks are read last one first, each forwards, and the
8 threads read every page:

                ra (KiB) parent (s) 0b9c0ae (s) mainline (s) v3 (s)   change
  every page         128       0.83       18.78        18.64   0.39   -52.6%
  every page        8192       0.71       18.16        18.35   0.30   -57.3%
  one in four        128       0.79        4.46         4.66   4.51  +469.6%
  one in four       8192       0.75        4.62         4.60   4.62  +515.7%
  64 KiB chunks      128       0.68       18.17        17.89  17.52 +2466.8%
  64 KiB chunks     8192       0.75       17.96        17.37  17.57 +2233.1%
  1 MiB chunks       128       0.50       18.19        17.94  17.60 +3392.1%
  1 MiB chunks      8192       0.71       17.93        16.98  17.47 +2360.8%
  8 threads          128       0.22        0.32         2.63   0.22    -0.2%
  8 threads         8192       0.22        0.30         2.21   0.22    -1.1%

Without the last-page check, one in four and the 1 MiB chunks take about
0.3 s, but then 8 processes reading at random in a MADV_HUGEPAGE mapping
read up to 36% more than on mainline. I do not have a check yet that
covers both.

In all tables, "ra" is read_ahead_kb and mainline is a79543c10b20. The
values are medians over two rounds of booting each kernel in turn, on ext4
in a 16 vCPU, 8 GB VM. Each table comes from one set of runs.

[...]

> - read()/pread() exist!  I'm not sure what a read-in-reverse pread()
>   access pattern actually looks like but are we even testing for that? 

I had not, so I ran it today: pread() of a cold 2 GiB file in blocks, first
block first or last block first, with no advice or POSIX_FADV_SEQUENTIAL.
Seconds, and the number of reads sent to the disk with v3; "change" is v3
against mainline:

  advice, block        ra (KiB) mainline (s) v3 (s) change reads (count)
  NORMAL, 4 KiB, fwd        128         0.63   0.63  -1.1%         16399
  NORMAL, 4 KiB, back       128        19.18  18.75  -2.3%        524358
  NORMAL, 4 KiB, fwd       8192         0.40   0.38  -4.4%           528
  NORMAL, 4 KiB, back      8192        19.20  18.93  -1.4%        524302
  NORMAL, 64 KiB, fwd       128         0.60   0.56  -5.4%         16394
  NORMAL, 64 KiB, back      128         1.97   1.95  -0.8%         32778
  NORMAL, 64 KiB, fwd      8192         0.28   0.34 +22.4%           526
  NORMAL, 64 KiB, back     8192         1.92   1.91  -0.6%         32778
  NORMAL, 1 MiB, fwd        128         0.43   0.35 -18.2%          2058
  NORMAL, 1 MiB, back       128         0.99   0.96  -3.4%          2060
  NORMAL, 1 MiB, fwd       8192         0.30   0.34 +14.8%           526
  NORMAL, 1 MiB, back      8192         1.05   1.05  +0.1%          2059
  SEQ, 4 KiB, fwd           128         0.51   0.49  -5.0%          8210
  SEQ, 4 KiB, back          128        18.79  19.08  +1.6%        524303
  SEQ, 4 KiB, fwd          8192         0.41   0.37  -9.6%           526
  SEQ, 4 KiB, back         8192        18.64  18.52  -0.6%        524302
  SEQ, 64 KiB, fwd          128         0.43   0.44  +1.5%          8204
  SEQ, 64 KiB, back         128         1.96   1.96  +0.1%         32779
  SEQ, 64 KiB, fwd         8192         0.29   0.29  +0.3%           526
  SEQ, 64 KiB, back        8192         2.01   1.83  -8.8%         32779
  SEQ, 1 MiB, fwd           128         0.34   0.35  +2.6%          2058
  SEQ, 1 MiB, back          128         0.96   0.84 -12.3%          2060
  SEQ, 1 MiB, fwd          8192         0.33   0.30  -9.6%           526
  SEQ, 1 MiB, back         8192         0.92   1.06 +14.6%          2059

Backwards there is no readahead: each block is one read from the disk,
whatever read_ahead_kb or the advice says. page_cache_sync_ra() only looks
for a stream below the offset, so it takes a small block for a random read.
lseek() and read() of 4 KiB blocks behave the same. v3 only changes mmap
faults and sends as many reads to the disk as mainline, so I take the
differences between them as noise. I have not tried older kernels.

MADV_REVERSE and POSIX_FADV_REVERSE would be new interfaces, so I would
keep them out of this series. Patch 1 is needed either way: programs that
use MADV_HUGEPAGE today would not pick up a new flag.

The rest answers your mail in the v2 thread:

https://lore.kernel.org/r/20261229195800.4346e02d6ae8285f37fe9737@linux-foundation.org

On Tue, 29 Dec 2026 19:58:00 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> Have you done much testing with MADV_NORMAL/MADV_RANDOM?

Only some with MADV_NORMAL and none with MADV_RANDOM, so I ran both today.
Seconds for a cold 2 GiB file, backwards unless noted; "random" is 20000
single reads, and "change" is v3 against mainline:

                          ra (KiB) parent (s) mainline (s) v3 (s) change
  NORMAL, forwards             128       0.70         0.67   0.67  -0.7%
  NORMAL, forwards            8192       0.33         0.36   0.31 -15.3%
  NORMAL, every page           128       1.92         1.85   1.84  -0.5%
  NORMAL, every page          8192       0.72         0.74   0.71  -4.6%
  NORMAL, one in four          128       1.71         1.55   1.67  +7.1%
  NORMAL, one in four         8192       0.70         0.69   0.67  -3.3%
  NORMAL, 64 KiB chunks        128       1.40         1.32   1.29  -2.5%
  NORMAL, 64 KiB chunks       8192       0.71         0.72   0.67  -6.9%
  NORMAL, 1 MiB chunks         128       0.78         0.80   0.80  -0.9%
  NORMAL, 1 MiB chunks        8192       0.71         0.71   0.68  -4.5%
  NORMAL, random               128       0.95         0.72   0.72  +0.6%
  NORMAL, random              8192       0.68         0.84   0.69 -17.8%
  RANDOM, forwards            8192      20.12        20.04  19.38  -3.3%
  RANDOM, every page           128      19.47        18.95  18.54  -2.2%
  RANDOM, every page          8192      19.91        20.04  19.46  -2.9%
  RANDOM, one in four         8192       4.78         4.92   4.81  -2.2%
  RANDOM, 64 KiB chunks       8192      19.76        20.26  19.68  -2.9%
  RANDOM, 1 MiB chunks        8192      19.86        19.85  19.79  -0.3%
  RANDOM, random               128       0.78         0.74   0.75  +1.5%
  RANDOM, random              8192       0.80         0.77   0.73  -5.6%

v3 and mainline have the same median number of major faults in every row
and read the same amount to within 0.1%, so I take the time differences
between them as noise. Backward walks with MADV_NORMAL did not regress in
0b9c0aeba938. MADV_RANDOM is slow in any direction because it turns
readahead off.

With 8 processes that read a cached 2 GiB file at random in a smaller
memcg, with MADV_NORMAL and 20000 reads each, MB read (10 runs):

  limit  ra (KiB) parent (MB) mainline (MB) v3 (MB) change
  1536M       128        4188           537     537  +0.0%
  1536M      8192      208901         38012   40274  +6.0%
  1792M       128        2698           537     537  +0.0%
  1792M      8192       75748         19349   19164  -1.0%

The ranges of v3 and mainline overlap in all four rows. Mainline reads 74%
to 87% less than the parent here, so I would not want to simply revert
0b9c0aeba938.

[...]

> > I can send the
> > code if it is useful to you.
> 
> Please do.

That is v3, except that v3 also has the last-page check.

> > I have not run your patch yet.
> 
> Not worth bothering, really.  Let's find a fix which uses the existing
> readahead machinery without introducing that pte-peeking.

I had run it by then, so here it is for comparison, in seconds. Both
changes are against mainline:

                       ra (KiB) mainline (s) v3 (s) change yours (s) change
  HUGE, every page          128        17.62   0.37 -97.9%      2.05 -88.4%
  HUGE, every page         8192        17.68   0.29 -98.4%      2.02 -88.6%
  HUGE, one in four         128         4.46   4.56  +2.3%      4.25  -4.8%
  HUGE, one in four        8192         4.38   4.56  +4.1%      4.42  +0.9%
  HUGE, 64 KiB chunks       128        17.95  17.92  -0.1%     17.66  -1.6%
  HUGE, 64 KiB chunks      8192        17.50  17.48  -0.1%     17.51  +0.1%
  HUGE, 1 MiB chunks        128        18.03  16.97  -5.9%     17.64  -2.2%
  HUGE, 1 MiB chunks       8192        18.08  17.41  -3.7%     17.91  -0.9%
  HUGE, 8 threads           128         2.59   0.23 -91.2%      0.32 -87.7%
  HUGE, 8 threads          8192         2.70   0.22 -92.0%      0.32 -88.0%
  SEQ, every page           128        19.49   1.06 -94.6%      1.03 -94.7%
  SEQ, every page          8192        43.80   0.51 -98.8%      1.06 -97.6%
  SEQ, one in four          128         5.58   5.54  -0.8%      5.23  -6.4%
  SEQ, one in four         8192        11.19  11.22  +0.3%     11.47  +2.5%
  SEQ, 64 KiB chunks        128         1.94   1.91  -1.6%      1.88  -3.0%
  SEQ, 64 KiB chunks       8192         3.05   3.11  +1.9%      3.07  +0.8%
  SEQ, 1 MiB chunks         128         1.37   1.25  -8.8%      1.33  -3.0%
  SEQ, 1 MiB chunks        8192         0.91   0.89  -2.8%      0.98  +7.9%

For the chunks and one in four, all three kernels take the same number of
major faults.

MB read by 8 processes at random in a smaller memcg, as above but with
MADV_HUGEPAGE and MADV_SEQUENTIAL (10 runs):

  limit        ra (KiB) mainline (MB) v3 (MB) change yours (MB) change
  HUGE, 1536M       128           562     558  -0.6%        557  -0.9%
  HUGE, 1536M      8192           917     906  -1.3%        901  -1.7%
  HUGE, 1792M       128           504     492  -2.3%        504  +0.0%
  HUGE, 1792M      8192           714     722  +1.2%        720  +0.8%
  SEQ, 1536M        128          3448    3452  +0.1%       3448  +0.0%
  SEQ, 1792M        128          2268    2274  +0.3%       2267  -0.0%

Eight threads that fault on the last pages of the same 400 blocks get 400
of them mapped with a PMD in each of 10 runs with v3, 316 to 398 on
mainline and 305 to 400 with your patch.

v3 looks at the page cache and at PG_readahead only, not at page tables,
and adds no field to the vma.

[...]

> Well that's the access patterm we're trying to fix, yes?

Yes.

Thanks,
Qiliang

