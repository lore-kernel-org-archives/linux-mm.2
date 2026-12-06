Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D1BB606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 03:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XOidEUSL
Received: by kanga.kvack.org (Postfix)
	id 4B5606B05B2; Sat,  5 Dec 2026 22:55:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 46C8B6B05B3; Sat,  5 Dec 2026 22:55:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 37C956B05B4; Sat,  5 Dec 2026 22:55:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F015C6B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 22:55:41 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 616FB802C8
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:55:41 +0000 (UTC)
X-FDA: 85512194082.16.928CF67
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	by imf06.hostedemail.com (Postfix) with ESMTP id 813AD180005
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:55:39 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=XOidEUSL;
	spf=pass (imf06.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.46 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796529339;
	b=FTO8/9VpVZgTxcx3ReoX3sfleYC28rL5HXbIi/5HeGO5OjPY0AhOHn6KbX+/ryFgfz5n6M
	fZKewpsU9rBWpDnKO3/rVWKtkMVKx3FmYKf2n4ew59LrDD4YVceZ2oL6eyjBqxJ7woxprl
	D+HHHMqgBOwInCCUTIhODU/REFlYokU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796529339;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JlGBC1oscyeyaKqEsRwmAT6adR5l6RmZG2lnSruGfHU=;
	b=fVWk7jCHiViUTYBzNSmC1lKsCKsxBVlv7POBVqTVWt8QkFiIwqB9ZEPst0SxaADpi3Y9HX
	p0SMo69uUIDFdfI9uFgO+217qqPUCIPiLxZnYGzlPKz6cXUTD1ZaF6p1POYLALGViQXQen
	VmSDRILbNifCA99fs2mAmCwTo3Q0kBw=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=XOidEUSL;
	spf=pass (imf06.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.46 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2576302c88.0
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 19:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796529338; x=1797134138; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JlGBC1oscyeyaKqEsRwmAT6adR5l6RmZG2lnSruGfHU=;
        b=XOidEUSL9rIWgY5qRpA30kXWz352zGP/PGKCInuGDmcRfuU44EmZITldnJFwiNesh/
         FgKP1Brb8sCjZY7QfP1KviynTW85J3fP9kxTtYTB/vyOb3Lp3ugZDYaWq/Kw+o7VuznH
         8EMwsXqR9x7SG1V6/g1ugwT1aOeTGaaFDlfQU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796529338; x=1797134138;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JlGBC1oscyeyaKqEsRwmAT6adR5l6RmZG2lnSruGfHU=;
        b=XQJRTCbcx/rMe2UhkzktN+sA8dfb2+NmqVarVBna6szTXKna7dejmRtrfOeigZ/f49
         zSZHb2hTqZ5r8KUm6EsSXn7ncnGqYt7zToCX9ZQs/czua7InwQcK5x2tvRJ/G4gXLY4Z
         46fjOSeG2bIW3f39deKNsLoZ4ByzkO8l0jpcbJbCtT8a+36VAyMTVEfHceVFvynXJNYW
         tdRe0lPhyNnj/ruv7UgZYHLByimpaWUqWcoGkO03DauXDgHhxnIG3CbiVuw36OCub2nv
         Qzhnh0sx3pe/TO/uxR2iFBkyMi/n2NmBLK62JH364dbTY3wWKP7P7mezrTj6lf70Fk6E
         fb+g==
X-Forwarded-Encrypted: i=1; AL+hErEgh718iWGsbRy/79w0jSSwijKAFmAbuw++KDBJIxaP3ZVwAu/JFunlSHRGnwxVf4vmZCBWRnUmfA==@kvack.org
X-Gm-Message-State: APuU4Z9+gqyjn4fJwNmFPeeO5bEeU/t/aqH5al6iDAXn6aFWraWdeRL3
	AJYWN0eIS7g7RqfT3hKiNUmhzE7ekqNXd4AuuhwIl46Gnk32YcfH2ujgZgueFqgvHg==
X-Gm-Gg: AZFdTZeuVu9Qvlso5jymx1QFe/5J5o0pMMV5Loc3bvOcjDjU8iwZbZuqn/jQm7y/zQI
	7EEm0rtJMBfru4GCFvqkXSev5zbDnoXeGjsHnfu+PHKAySykmP9PhQH2nOFQbry1mPAUmqsA/A8
	bmhfqcmv4rFGi4or01KW+qzZTPJZeo3Mc2O9NIv+kLhGggqhUSnLFrtmKh7dNpx2tj9cUUjFsVO
	WRxGNSbswElVWxySC7OX+OhS3769CMnj2LiEgxd8hZMtkyn2jhWJzCekI9zdxDlGY7C8nD3ggfF
	tOVuwgN44O9DSf9BvJDJXgbYyMFM34hcgr5y3qTr4WjjXs9Hj3E35LpgZgmYD6wdF2AhXc7Li2m
	vruKy+8XwHKeg1S4WhOUkGRiIgAh17xG/PSkw/fYg7uda/SkcNdtpaLXpPntUhSNUCSF70Nxxm8
	eWvYxPiT5SZVjXSWd7rPN7Hn2pTuaKN8ptK9rBJv6DCEoyecDxnT+jBEPqoxCs/jA6lwTyNqr8p
	c+zspb+DycBXt5PGg/b0mCubZGMcKBr0cgT8LWw2x1b+ne9QHtqI6ynWslvQQHLC6fdcXyLeVhU
	PMclxLdIKCCxhVaYNdTkYFlPC51A75DuS/lyb0gU/FGGA0czmMU3d2WUipzm5WhuKRn0
X-Received: by 2002:a05:701b:418e:10b0:1b5:b911:d048 with SMTP id a92af1059eb24-1b5d713a70fmr6819401c88.34.1796529338163;
        Sat, 05 Dec 2026 19:55:38 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm21870463c88.2.2026.12.05.19.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:55:37 -0800 (PST)
Date: Sun, 6 Dec 2026 12:55:33 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Yosry Ahmed <yosry@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, Barry Song <baohua@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	linux-mm@kvack.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Message-ID: <axTcYGKlBli05jpe@google.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204035642.582133-1-chenhongfeng0212@gmail.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 813AD180005
X-Rspam-User:
X-Stat-Signature: eepe763xzyanrxqprcso9h4g571ouor8
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796529339-27374
X-HE-Meta: U2FsdGVkX18nnYmMp8D7g99fRkljoNi1JPc9d8/qhLzKyHbc/toSqMFtuXiHWlQ5VXNaANbvpSAZ2SLvPwyD9UQe6o+UtYCJTKz2Igy/tNRffDhub6M2HkvMq408hvacWB7xBhxCLZPEzBWEQiMWUqIz7qPEUcKeD0+j6dOlZvsvgH/1alTUU2yPzNiAjA1l7ikPbM/0toTOT7Vio9BC+ApDA13NPj+yBYX1lDL/FjQOCvEQUzo1cm5ljAu2gUTaSJkmC3dBUUSIegkcdDJ2SAUi4JCxusPadZiSOmI/8GGzMDOv67u7PciON9XJ8h5LT+1H9ymgSfXBk2bBqHyZN71P6wtEK7QykHdAeeYihZQB2s+oI/rLmYxIULUddxYrrP2meBy+DiEr3TGOdoZnZr6GbkO/alxAZ+YP4h5fbb++SlCg3UGIhB8FP2jhIPdGsl16sqgjqtp0yt14LleLuuqh3UsNx+AbuP8kBtECRcaFNY19wowdh4znDeL063zonAwZAKsodbMboYzp0ClyvGK7QZXT825nj4UpXdvieyZ9Tfplp9Wmf4XhVr+dk3MTjJHIQNJ63DazJOypL+wBczzpUUJaJhH9xJYWuxHSuHoPq709EmL26uveWuFRcdU0i8zMO3BKS8s8sstln3GZThr0abK0FLbCY/KT5PpJG7Bqn4t7jLn6f5dEHgoVihEOVgH8GvP7KY+EYESP4fMhdn/u3m9QgLh36l4N+gLOmOHp7I728moU9i3eMNorUDPSf7wwJ4PQEyxmaR9XlzzcmZqVOFoyoLIImVImAbsQ4Jp+Dl1RgI9Lb8HakKB8MEtbPd6RvVcInhCWzNM+faXXW0gdEwDjf8pkMtl2ZQ9HuuSjV0gsHtjvFHTqqWDQPL9O+T/9ryzVAcN6zgYwVESf5pzZOyEVvdstH9PSE+m02elRBnPZkY49WWNH7KxODJ3Bey+AR6O8plCjrJZRXxb
 DKGFz+5c
 AA6PnbBhaahF+VuOj82iweVBvmzz33Si6YwrVLWIx1alW14wfhczEevfFyCcho7N29RIm/6mjndbiIfOrL8mySZQhZmx5xvz7LJW0VE1ZzmCeIZaeK7nBmf4hgDaU6U8iITSb/c5RlcWAoMpaQmDm0tl1GOw1SJGpF3PiupqBPRsU2+xb5Pbb9ULXwvwGZD9AVAtDYDhvcZmcXVYs9UEb3+jof+4WCxhNiHAwcgMu3gwjwE6CLMVZtc6z3wxtTqRCdEQV8aY1i08bjZu7ef2MaE+hV2aGXAG68O3DMi79Xf7ClZ6jz2hvqITqmduH+7qDcU97JwQRWQnKECoYDyBNXrhinmK0dTP/hGujOopCKxmDWcRSgICsxpTDgQsc+wAbGPF3pIBz+fmYLKUiPo0wrI1wXIKwJehvDa105EYKHIarW8XBuLoriI+eaDqsn0qKgr3ZGcOL0Z1EMW64UelQNDPqQLGpd65wczgPgHeZkkuhQxc8ZhmiRX8LilYzwiRzRxpPjoQ43zIGvW+vCe3PQ0kkprQjd6YUP5OJBXOsjTKhr/BbSylVzu0w5aNGTos18CCxiTUNxnG2nWk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/04 11:56), Hongfeng Chen wrote:
[..]
> @@ -106,7 +106,7 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
>  {
>  	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
>  
> -	local64_add(amount, &stats->stat[item]);
> +	WRITE_ONCE(stats->stat[item], stats->stat[item] + amount);
>  	put_cpu_ptr(zram->pcpu_stats);
>  }
>  
> @@ -115,7 +115,7 @@ static void zram_stat_sub(struct zram *zram, enum zram_pcpu_stat item,
>  {
>  	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
>  
> -	local64_sub(amount, &stats->stat[item]);
> +	WRITE_ONCE(stats->stat[item], stats->stat[item] - amount);
>  	put_cpu_ptr(zram->pcpu_stats);

How about __local64_add() / __local64_sub()?

>  struct zram_pcpu_stats {
> -	local64_t stat[NR_ZRAM_PCPU_STATS];
> +	s64 stat[NR_ZRAM_PCPU_STATS];
>  };

Is {WRITE, READ}_ONCE of s64 is going to work on 32-bit arch?

