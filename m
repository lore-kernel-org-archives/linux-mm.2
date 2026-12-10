Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFEE6606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TtvlfKBU
Received: by kanga.kvack.org (Postfix)
	id ECC176B060C; Wed,  9 Dec 2026 20:59:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E7DAC6B060D; Wed,  9 Dec 2026 20:59:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D6B446B060E; Wed,  9 Dec 2026 20:59:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B54056B060C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:59:57 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4512D120600
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:59:56 +0000 (UTC)
X-FDA: 85526417592.27.89382FC
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	by imf17.hostedemail.com (Postfix) with ESMTP id 74B4A40007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:59:54 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TtvlfKBU;
	spf=pass (imf17.hostedemail.com: domain of nzzhao.sigma@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=nzzhao.sigma@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796867994;
	b=EEjXe+A7pJqsJfoYF28BfLrLC6oGLXP3fMzd5tx/tAg4gVChqFGqs//U2TpyVlLCRnMBqs
	6/yBkIP4WnMmflowO7lisJyMfznrSgjKpjlQHSO0fzNn5DcD8lZJ2Nqn6cuuq/8p/F0bcM
	BthSA4rRQU+NBD4mIN50ny+IaKZS9ZY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796867994;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UHfZbre/QOFDpjqyMfEL8oLzH5rL5xwYQgec2TAvKzM=;
	b=CZGi/fCJArthjxYMzvdRqogpooDCQtn/4zsjsNA9en6qz+BGMMqE6o2bbBqX7Qto+RPnx3
	KEKUsqlCgGoaUEngHEmpaIV8cZmnEJW5uZbsxkuinbgb0GbvXSc844cLUHxLlTOXcVyiOT
	jDCow2MPNL5ImyxqU9DclwLu1l32cnA=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TtvlfKBU;
	spf=pass (imf17.hostedemail.com: domain of nzzhao.sigma@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=nzzhao.sigma@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so353093a91.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 17:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796867993; x=1797472793; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UHfZbre/QOFDpjqyMfEL8oLzH5rL5xwYQgec2TAvKzM=;
        b=TtvlfKBUkXg5ahQDUsW7QnTh6E104Gpj3eoG+lKOpJVbINel9x0CRCSZW6s3CMU9Cl
         bPmIGIH8dmH2G77YOzl1qshEafDyH0OndUICNqQbXbAmd4KBya466Maweu6LEs3jUw83
         5TFLy9j/Q1mTKqY8FAbwbWX/gjcP1vJf7yDe9fgtRcWLNJvD5cTwKlf/o5zfhLAL8dEZ
         vtz3PafMvjyAKhWLyPKSY1WxZ22Hm+C5CLfAKnDSIO9BmFC/Q375JECaAoUUMLqi3aqa
         A7yk13JI8ua7g3KLMOKTaQ+6xgtHfn9gCxyigDs30dTEITdL6/AwUIip0vo5yt1cJgfZ
         Jf4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867993; x=1797472793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UHfZbre/QOFDpjqyMfEL8oLzH5rL5xwYQgec2TAvKzM=;
        b=Urpi+Fs3BUNEukqsWpIrHRM9Z8lu/yMhASXWGDUaDa+/uLxck+AcT2MVIsnoc+L3EZ
         lC4z0eo93i3FYHgmDwB21UM7Wnp8F6Pyvmg0E4Of/mYOLk88gy6mC81oULNiM3XN1ZlE
         IqHREpLagONcx12wcYSwxdqI8BHBzZYw+72nVfqHHO29MRiOyInryuYhJIwrMkLL0DIy
         Yk5Gzn2cPYlG44jJtj5gd+WY3EN+IUjrMCV8zufPETX5TbYEjp3buRMGYAVuJPhFfRKz
         E7yN1mmbuNeIIHTkHMeek43De0FXFUEbYjJTsze/TLtpgujZpvR3mut4/Mu/Dp/HGGqk
         9HJg==
X-Forwarded-Encrypted: i=1; AL+hErGzAt7c/fiuksuM6rVu5zpT9Y5ZYFqGXZ5Ccu+lIwrkJQxOL22ZdzfDNUNCEF5SKuRssSHOzcjW8w==@kvack.org
X-Gm-Message-State: AB4q+uEHFNb9G9oJDGr/022XkTxKz4+n9eztC0Q8JV8yhKlnwoDw/OH9
	BB6wNlx9hIOz4TPISN1iV9w+pxo4bZuub9NRq23TW/BcjJskoYLyBACv
X-Gm-Gg: AZFdTZdBP7Q6a1DUPoli/Y9HNhmG78Zsw0E50n7DL3GUxZxYtrzDZ7ZR7DMsXlULCz2
	HLtHNXmcIXz48u8tmj09ff7GKThkatNsUdvvLpywJ17mrbmlav0eJfjEuIEZJ+GWpGJ0nWjL5+w
	qlHQoH3VmluUZwwrOBd27H1UGjgF7PTKXigcGa5wv8jjMvdb548OiE9sAzdSG0Gsb5xkL8U9d81
	YeV6W0MEWvtp4srFd03K708RWk5q7v/QJZOtRon6JZJxuxMcZYKHkR2c/uUAlMvIoYDv3StsZtQ
	Cp+E6Gf03o5azvCEdgt4vq6exkRfU6DjLcVH+WxTjolH8tk3/RYUBs3psKLBYpgKKc44LGWA6RT
	6XKYQIRhRQV9BYFxcoOZnB0dEpZMY6f3tYUhy09zPNFMRL1l9HhZ+588UjvLTV2Y8Qi1sCefO6P
	GxG8/TAxKZh2qqSqxFB7XOSqqjlzQH7cI048x+tkZWRg8Fp8NNv4fr9YuNdg4RcjSvdLOF7Y1gX
	MVrQJvDSlDtewGRyo8XKPQ/uM7q+0WZqYLPeCtStRd6TnP6S3EPz4ZvmpvBXaDJv5UnwG5biL97
	hC6JTBkYGccAeOza4IEZi0UfmBloHk9P4E8OAhxlqonnqt+iCga495TYUPwqfasI3f82QnVJh0i
	9YKq2xp4PUytOpQ==
X-Received: by 2002:a17:90b:5744:b0:3b0:9976:c1c6 with SMTP id 98e67ed59e1d1-3b86f8605e8mr4547919a91.66.1796867993201;
        Wed, 09 Dec 2026 17:59:53 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35857csm1550575a91.3.2026.12.09.17.59.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:59:52 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on no-op runs
Date: Thu, 10 Dec 2026 09:59:46 +0800
Message-ID: <20261210015946.3091992-1-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axlgXxHq494C22-B@google.com>
References: <axlgXxHq494C22-B@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 74B4A40007
X-Rspamd-Server: rspam03
X-Stat-Signature: kqxscu16mus41p8hwmwbyonikmawxxdz
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796867994-282407
X-HE-Meta: U2FsdGVkX1/PdfJpmw8W1Ag/aMhLisrImX5QXFM/A9nPaBTkLipEm0vt47AFGBc7OpCNllbpr1UUKC5ykp8HbSiOFL7T588vkcw94s67XihNuQJIFj+5bjWkxaKyuZRmaIcQiJ/cRaA1jaOMGjrNr8dBTiVq5wfRjrXyc1zp9ZMCetcL5aR2nuCqTGbV0+TbSvFvYJ7SMTW0vm8tP94/2HndFTd/grwmbV6bkK0cd5v2Bs6ydOyElb2dFm6o/z7dLmKy3DoyPzVETR/N+69/hsdgkrJIhkdNpuv11XNAM+ootAE9OsXyav/uLYfSxX0UpfqlZZIzNCZfiUS3PEcATVt0Gj1yhQwd1ryrHZm8SH9F4xkEljsUnwuP4Z2n+eO5RXWXgefi8ENCVc5Xm5qIvdkXWPdeAKmGEN0MCKn+B6Nz6zihtwrUhyGuPRGb8her4reUaGc4EuW1AW/Ar+60lKCoeGWWAhDeqB/H0A/tCBnrIZJYlto/jnJcLQ4eTpuZf/iJcWZ6Q2WPGmjdGWIzJThAD8CmuMrHajznFWzP/ggn1oOW5tQJvD8uvcsmcCY2nhS+CCJD+Hy6G5vP7H6PNu+tpOjOkXYRTbq5I7HbgUdLs/QvNCM5AoqV1FHP3fIQRQE3iT4hFf7KxK18ARusLmIZClc89jxUI0fAdradz3qeea0GXBdW2ZdZFYRltkO60CYk3vVEqOIXWqRUZWtmHlcpiOO+OGdbboGoVX7RywrezVPoXiGOgKchj5fF1qkyHlFUlDl78Zba2WrBUfFVYce70wXFShcIXdgN5qxYjzLgxMXV112Nktc1zcDUkNGGA4lGcC8EdIBi2llnOrLNTuINgT4VTkGZpeTlBqfZw1x21KG3kwwchUkhSX7fp3v8VwZISvM75XNAf6hBrBfM03TT0t1rxZrYme3l6OILv4AaAZGja+88HLjeX/kb0VGWr/90aCDQcra3LBUKPLd
 wFm/PlBj
 EdCWWUBlwjS/zE30wisK/wK/ycBGcTuMPjUOuVKnrJPVDwBhypgoXKA2XrIowQCi9Ztopu9KIbNFZdUYTqN/W+rxxrFDRKB9nfDua9ILFVyFtZa1zzSWXg7XwB3PMC8GYUHq/dVJaBctBbEsVGGiCcOIG1fRx4DjPChCl+stByrfRVQNToO1GF6Gu/QYORsp0CDiUiQ7VGAVcTxa37pb7fso9de/156imjlRiJW5gllSbDpCFbJt6iNUIsRtEyCqhqEZIIq7RO25wDpzXy1j74cwL3mgXMG7B6U6C6X/k2V2Mwv/o9ym3r5sQEiSlwZ6pnooOV6NOh6ny8gYbWDVBGnUF4rncl0cJq5JUCGdJhRqwLr1Xogg1vvIVLZvjcek5MwCcdjc6VfSuyy10Fy/0+m8a+ZgjWjYsfttFeq99D2DK4leOpgpeX1Wm35pNq9muK40M9oa47BlTgncon33abPM1RY5Z2jypQWkVL4iNT7ZFkpCXbR+YEupjp7kWB7u+Nswf400ZR3g3Sq5FTggGQUPjwrhKaZrW8H/JjptKAi8hIgwsXPMFkjy453X/I8ZKdRXVMCtPblUjN+J7vvDLIahR46l/8ee3jdUGpn5dKr8iXyng5IyldTO8nNnR340JTRFAcKMSEbcAQD8S0OhcvhkVl4GnzMikUNngcT1ipWvvqyCMccCABoUz1w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sergey,

Thanks for your quick reply!

It was not until Barry Song pointed out that emails from my 126 account were
consistently landing in spam folders that I realized this issue. Switching
to Gmail as the SMTP server finally did the trick -- glad it made it
through! :)

Those 20+ recovered emails were likely from when I was working on
"mTHP-friendly compression in zsmalloc and zram based on multi-pages",
which is currently still fighting with feedback from Sashiko...

> Hmm.  I see.
> So fixed timeout is not that bad.  We probably still can do something
> with the backoff, just need to think what.

From my stress test data, it looks like that. In real-world Android
workloads, we often see mixed scenarios: when memory is under low pressure
for long stretches, we probably do want the compaction work to stay backed
off to avoid unnecessary worker wakeups. When memory pressure spikes
suddenly, 5s might be also too slow to catch up with bursty fragmentation.

In the long run, we might still need a way to detect frequent zs_free()
activity or directly perceive the pool-wide fragmentation ratio at
zs_free() time, so we can wake up compaction in a much more targeted
manner. What do you think?

Thanks,
Nanzhe

