Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27B27606A330
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XTb+Cz0k
Received: by kanga.kvack.org (Postfix)
	id E88886B07B7; Thu, 10 Dec 2026 06:55:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E5F996B07B9; Thu, 10 Dec 2026 06:55:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D9C956B07BA; Thu, 10 Dec 2026 06:55:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A18036B07B7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:55:10 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D523A1C406A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:55:09 +0000 (UTC)
X-FDA: 85527917538.23.47E4A74
Received: from mta0.migadu.com (out-38.mta0.migadu.com [91.218.175.38])
	by imf07.hostedemail.com (Postfix) with ESMTP id C27E640007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:55:05 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XTb+Cz0k;
	spf=pass (imf07.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.38 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903708;
	b=T0MZMsyVCL//GtxtqphG5uID5ceF+vlNJv2v4Wj3IG55mtkvRQhP8d9w0zHlOYITqOxUsO
	ZnQRQUklbcMMrDEv9Wi4mUyp8VNcNzKSw6fBROK9/e1woHfHWRCVgpbP11Xk2UEhcXLUt7
	kKdXbuflN3mH+WQJpZt5B5b8juTfmmY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903708;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K5o4XUuwCP3wvHVRX48XxZ7ztMqAFo3QwPKwHE8+Xt0=;
	b=K4r6YTvQAYvdMQwfNaUxNVhuIkUtZ9DESVDkuWsuotEG5RUNnciXtxLGL3sn+POx7cSwhg
	ivCE2kmOdjSA2M98ULwdh/jS5iZ48eHclpw5j2mFy1xt1MOwgpfVqwt/O6neGzKNbKYQbk
	fYQW4D9rCXyFqU44Vcgx7W+lATAUApM=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=XTb+Cz0k;
	spf=pass (imf07.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.38 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=YAcCqK5BTOp1+CDcTHpE6coeZBumd1ZOnFby9+M6rZY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796903702; v=1; x=1797508502;
 b=XTb+Cz0kk1mVNR3TIuHOnrJeH/f9s1Yfun2BW7Q94MwxwEzPRL7vzkbtl7aztcnBJbjzs73b
 EByRxNzIZj66GsXBhi14UuadVB/ktSC5OI4oieF+YEsiU5lmKHLb1FIJoLJdt93UNCkLE2kKsvd
 Ed9AkWrRIX1acPCrriubZnvM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id c6ba1e03990fb2ed;
	Thu, 10 Dec 2026 11:55:02 +0000
X-Mizu-Trace-ID: c6ba1e03990fb2ed
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: ridong.chen@linux.dev,
	David Stevens <stevensd@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	linux-mm@kvack.org,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>
Subject: Re: [PATCH 0/3] mm/mglru: fix cases where the memcg LRU stalls
Date: Thu, 10 Dec 2026 19:54:52 +0800
Message-Id: <20261210115452.2307048-1-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208-mglru-aging-fixes-v1-0-7005cc8d3f9f@google.com>
References: <20261208-mglru-aging-fixes-v1-0-7005cc8d3f9f@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C27E640007
X-Stat-Signature: rp1yzf3yy4su318jxo1zi8ywnu33kz1w
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796903705-617139
X-HE-Meta: U2FsdGVkX18eUowbtSOjdm6OuOx5ZjwW7zLmF/4MTRvVgmkPLXqfYraQsb++I53TwrtaFsrovpmRiMEhzPdvGUkgceov93iRd8V5CMD29y3vf9fVIpKHum1dT8um6H2oUVl+ZVEYL+CZNVyzBOlvZ2/AY41IYWiMhJuHwG2uDJZmnNP0F5bxpQp1yMUFiPLR4zT170ONJ2OqAxes8fq5Zvue2aIAFyxYkvTs1OVWusF0ry9dSfkSMjRK6ewDqJoI9PINrSq5q6a9fqslpLCiusBdVFDUIKdQ025ruhkXYCuh9gzBljO4p6sLsDFvDsieN4nlJzjMp/6+rQQVQHGOeLu2B4QPaf+YzMgdB2v48+R0pZ1f6w8656kRS083ZeFGRSAaLYUYze7TGDzQl6GGvdIecjLJ1LYGfVfsVautdjUpPyTiE1qW4flRgEY9kjGQVm4qxDqI1Fl3GcTMnIuBQ5RQg1H2PZECzH3bYMWNUoD+ROq6lcDdvWOg9qe8s3HDPs1T6N/WKd3se1i50NTDnxal1qIw2m0PkTeC4DI6698FIEvZTjVwidiifPiOOhZjLUwe+ZCwy9Y4p284WLJj4J5SMfCQdXov/EW35n5DqWDk64j8kfZMwI2JnNi6c/CuEf34Ze4CLBLP+YiUGNq2EHTUsjwHiQ5Jws/iwh/mfPs521NXzGGjj623sEyGmPFAc8OjC684xKwB/DwaLH5v30hM12liSOUytcQauByI+Bb2Min2xQJrECVN5UfOli7bgIZ2CW/M5bZg4osovgGLdN9v+/zczBhQ9RSoJ7dKwKtbNxKrXF1/qhmA4ZKCyJuf4f6G/TAZPMV2dFQAYeGGQEdbiAWLT7e0zG5JUNA52XELmYWqCLy4egAqW/eFaGwKfh0WXrvHipFtXQN/u7bOK/SIupfiSmIT4eObCpcrnostosiUSe1SdrlcVlOjf3nsPwze2goF3EwUDXmECSZ
 RPG9R0ku
 4duVR3V+ZVv4JljEPzOk/HWHZ0UsqtzIw5aSAeCQQZAJpKjLCFisc/4LkeMn+9whzSndAGuaMiqWvzU2Vx6ikkgIT9A1UzIR5Z7Y4cw7FsVqnKkcc2fsBlfx4Rzy6nCnHhZIgfxv9jACx3UyLqFA1UQE2p0ZlVOCvZVcA8Q0Gx+BeYQy1GLOQylZoauTWL6mff7rmfg2kakdGq5AJ2q+0cGPxIlojmXDLrxxYGm2M+tvhNGkfLFmwEwihJYz/BDV11RxGAQ6rw3kVCH5UvD5+6zxMDH2NFnlVrb0r6Ik8u1zqa0rTHJoIYzjvJY8qbyUTE31jZyp9n3ZDbVu10mbFnmQJ14txlhQQtef4Fer6J1Usra4DS4io1RtC84oCtPmqXjDEJIWSNeGxTEtEoBlkIOJEB210kmcA+vp2KnQVhInf7KDGipEsNGBuGCMf9KfH43ubqgtQUx623BpoM1eTQd0PnQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:47:09PM -0800, David Stevens wrote:
> Since MGLRU only scans memcgs in the old generation of the memcg LRU,
> reclaim can stall if the memcgs left in the old generation cannot be
> adequately scanned.

Hi David,

Thanks for the series, this is a nice improvement. I gave it a try on
an x86 box (mm-new fb7215802075, 8 P-cores + 8 E-cores, 31G, zram
swap).

The test creates 64 memcgs of 128MiB each, all hot, and runs 14
threads that keep writing 128K to the root memory.reclaim, so every
call goes through shrink_many(). Each run lasts 5 minutes, and the
numbers below are summed over 3 runs. I count the calls that
took >=5ms/10ms/20ms; avg is the mean of the 3 runs.

                   avg      >=5ms    >=10ms   >=20ms   activate_anon  steal/scan
  base             457.5us  47791    1207     54       12.61M         91.2%
  + this series    455.4us  41427    633      53       5.83M          92.5%

That is -13% for >=5ms, -48% for >=10ms and -54% for
workingset_activate_anon, with throughput unchanged.

This is related to an RFC I posted last month [1]. When many
reclaimers walk the same memcg generation and only a few of its bins
are non-empty, they pile up on the same memcgs. The RFC counts the
reclaimers in shrink_many(). When there are more reclaimers than
non-empty old bins, it advances memcg_lru.seq and splices the old
generation in front of the young one, so the reclaimers spread over
more bins.

I applied it on top of your series and ran A/B (knob off/on,
alternating) in the same boot:

                   avg      >=5ms    >=10ms   >=20ms   activate_anon  steal/scan
  your series      456.3us  49910    750      45       7.09M          92.7%
  + RFC [1]        456.1us  40183    562      55       4.79M          93.8%

So it gives another -19% for >=5ms, -25% for >=10ms and -33% for
activate_anon on top of yours. The two changes seem to address
overlapping causes, since the extra gain is smaller than what the RFC
gives on the base alone.

The RFC has a downside though. It advances the memcg generation too
eagerly: once the reclaimers outnumber the non-empty old bins, the
whole old generation is spliced forward, even if its memcgs have not
been reclaimed yet. On Android devices this made reclaim spread more
evenly across memcgs instead of staying on the colder ones, and we saw
refault go up. In the x86 test above all memcgs are equally hot, so it
does not show there. I am still looking at how to make the advance
less aggressive, e.g. only doing it under higher reclaim pressure.

[1] https://lore.kernel.org/all/20261119065043.398-1-ridong.chen@linux.dev/

Thanks,
Ridong

