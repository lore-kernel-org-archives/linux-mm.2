Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46167606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YGKdVJ1F
Received: by kanga.kvack.org (Postfix)
	id 654996B05D2; Fri, 11 Dec 2026 14:11:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62C346B05D3; Fri, 11 Dec 2026 14:11:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 56A056B05D4; Fri, 11 Dec 2026 14:11:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3655A6B05D2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:11:53 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BFEE91C45D3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:11:52 +0000 (UTC)
X-FDA: 85532646864.01.CCFE7C9
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	by imf13.hostedemail.com (Postfix) with ESMTP id CBA7620013
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:11:50 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=YGKdVJ1F;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf13.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.169 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797016311;
	b=Wu9ydLvOZzGYBlGcT3eByuYTvC2vU32c0JeOh1AhNKQHiy/dZVNT7VfZWqt+q22luzLr0f
	C7qrPgEfxNraGNC4EEdYrZaz3ShZiazeGdyXEqGJcrbQjCshb2tEXsksEv/yaLGRzb0NVt
	ws0j4/4pZAeo2mbLEn9P46Hq45MOG/s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797016311;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qyXd25waYfWM8h8HmQ2nkpJAbpNVP39Po2BU2eYrT0c=;
	b=ERUMC/MWzBvraLnOovOoP5KhFc+w8oSreGAMFPjSXdF+yCQ+cWuXvgqcohzyK3MVQVPf8s
	YmDBzbI16IcjP3+QP315rO0dA9gdyQ+2RB0vzlLe4B6ZQir1tPwWc4IPxEZfsKsyu9Yo0O
	rFGcdiXmwaMlr/xHjwIXhz1KvfB3bts=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=YGKdVJ1F;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf13.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.169 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b335eeb340so12963777b3.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797016310; x=1797621110; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qyXd25waYfWM8h8HmQ2nkpJAbpNVP39Po2BU2eYrT0c=;
        b=YGKdVJ1FdcGMx9GA05jUpHuz5amdMKma7BS76pTiWO3jCKhIrON2lXnAvPZGcS9sjc
         UisyE5CR1eQvYZwQ/Ru7j/2KqUHKPHis+wsxftyjDxGFbgFX3Nt+5+y3pG16p1r5w3Gs
         xE5KZvP+s+p62L/Bn744U7qRUj7Pjx+G9L9jA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016310; x=1797621110;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyXd25waYfWM8h8HmQ2nkpJAbpNVP39Po2BU2eYrT0c=;
        b=nVK4DBMYPP/4v+IWukihgdt2Xg+R2aGTdbmyhmIFLTnIPt6GvWZKPp07YgcAnKQiuW
         saJuMtr4URJjJS6+/eeczt0FpaIiD5S6BV2tWhJG9VYpVUSLPANnGtNLfYiBo8xcaSOE
         +QKXvn7gk8sbnqlhIN2JqtfsprXEwsQbJDsqyB+pTzgraabXCZO56kwgwpKi3hVw6JNo
         jBSXWpntCTumYMTqZQmbO2PslbD3n1Pwlm+oi6Qil5ZadC8RmbZ3zR7/j2UkAKQ2CGT3
         OcDl3SS1mfeoLlJvwKAyLT1hTa8PtA+UCnbeb5tU4B4Qcj3u2WhEbD3fT5PaBGb0Ab3Q
         ENJQ==
X-Forwarded-Encrypted: i=1; AL+hErFi8WTl8jkIjOMNp8+s8wu0fEipB7yTf9V5CKD67Mzf3WMmT41/jhMJMZGvdrhL4Zs/8hb+NaCgGw==@kvack.org
X-Gm-Message-State: AB4q+uFhfVoy8ZLbTpD7Nwfhpoj3GO9ubGEjd1B20WKiCnHd7U/a5wMk
	buHW/IDCShQKDOQuVZ6aOp56qhDf33nNnzGwr5CCxY2wCsmAyBqPbbjrudmgwA/dBbrppuzfr/y
	GpTxyw0cdpWOYjxw=
X-Gm-Gg: AZFdTZffV4QoXDZhcY87rHLMo44ALbYu0o1Fv+UCTESlt1aZP16NylgdY6IRTBoN1bv
	eNnfOuz3Iw23OuwodEwO5ahk4IQgJ5BZPlhC615ZLRVYOvkv6HY/5fT5WdsZRH3vXyN6F46i73y
	NGaw7VVVjVwBFcEYwY1XmAR7SDzFF8wzdyQCZlFznXgxZ08d0bRKFv276uuSyQtIUuTUR25Rejd
	5Cv3/tFaGNgTwMfLpuZIUO+lHya39UTl/c//YE1XYVZQCNyUNISfz7ZhyNklt1K30DO2jgmho0E
	VyrFxH/s83hItrQo8MQgH3cvEto4Ep1mbqKzb2H5Fd5ciXdCG2Sxibh4LH/hqCVQx8mt16HQ36v
	gMTGAubH0n923IuK9xaK61jRc6536KMPe4uE3vbvaqlHoxQESI07+hCNSstQkN9khP+NaTQf6p5
	0u7a/CRityskSwQ3zaCCFwYg0Nh4rULhjFix3QdDD10HfOjwABoettowtc1mLY/CU+qmGZqCNUB
	enBlLFoYI/ynvQ5ACsoDM61pHklZazidbRx+zK7WaSaTl0ClgDm7PsQKO3fpVxSV1DQEYkl0fMV
	DhAQqNsGhbLUxSVsE3o5bE/VQODOSjGMVpqnIPuaaShZ0C2oqKZ8a4XggD+Ush1mX1WMv6j5zQV
	ZlMnqk3WGCyHihrjIMtBTKcZID2HZtvpUV8cLM1h6aU2QE5XptefNwcjKd5an9FoV9GntkfKDrk
	iX8CKUlVI4TJgxKKmdv04/ENukM9XBLyDVD0yA665eyy/BlYv3t5g5Ie2/+Yr4m+8mjVMzqUa2f
	EatmNEVIHH3IFbAF2M=
X-Received: by 2002:a05:690c:a188:b0:8b5:a078:1ce8 with SMTP id 00721157ae682-8b75ead7826mr13433267b3.64.1797016309788;
        Fri, 11 Dec 2026 11:11:49 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec1ca10sm14185307b3.44.2026.12.11.11.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:11:49 -0800 (PST)
Date: Fri, 11 Dec 2026 14:11:47 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
In-Reply-To: <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
 <axmSHD658nhKrC8r@chrisdown.name>
 <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
Message-ID: <axxK87BxpolmhEgv@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: nygwz7cjrks9gzj4atamrfb3yxegoh1h
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CBA7620013
X-HE-Tag: 1797016310-494669
X-HE-Meta: U2FsdGVkX1/40ps+52cMbVaqdLfeJ2v1sDJfSMWsgJwcnEmJjewNAehZIRytm1NH3Ct6gp80f4/QUV4J8DqKlgoAHHL1anRc3m8+8MeyZGzGi5/srRi3rnO0BV5XlpmHI/1o9nKCc5KFP6karZbQYR3A9QRFakvtRNnqfT5krGTDQhrrqnonNCnGeRfjw4I375Mrf5f7Er1wR5+rXZ0HBTU37wsHd386bPXPiNLMCKUQKQlQgR5+/bjL/vQFLEi8L031Guu8+oMEdESPY+1WGVrYle39C5NRTRfHV/efxSc3sNgrG/K2kuWtVTHDnGsFqMn54WeOGtCsCSRdoTHDPkak3y1ErFUehkOLnuq54uAMiM2M1wDGMi2UNwcRstPmWTawRCCKSVqidBKdWMKCL7pCqkxJSBLIVyfG+sBps61D5zEcuHkvvWHR4Wygj/4MQmNmkXn8XBdtZl4mWD40RHuP2+w5B7yc3Tm+CY0JjKKMEy7D0dW9rK+EoRp72OYaQl6e79I+o+b9DDOqHyNpQjpK9kzCErk10cwLz39tnNf7BJL9UzQQZwmKzX4vkb9WunD1UHPlE84TxrwqftmRFeHOH3JdPCmvtwlePoYa0s1LeqX2YN4wwfw80QvEAqd13gLDKcSlu1qmrMMTCjQeYXK+iDL9dnTuNNxusy4PXRri473upVcUQdUhsmA85w3Qa4AWQdr02odX7z0ljT0dnkCgaP2vNUQ0xaHbzO+/S1pN+oH3qxFX+2zHtXm0LGFXlwCu9eEJiZOfWjNipvLmedNryTuiLCpCLx9trF9dmvRjofox/iPM3BLv9NJgy6lWg9P1g1x/cPMQztfL+mR9WJcyirx0is0Um2St8zpJv6Fzf/pbL5fUHJnUiRr7bg6kcM20GHllBs8ojj4rtbgRHZNffAxzZ5GVoQVOl8W+SPigse4t/7HVH//r47vPuwyiNKWSq9gSJC3zabD4bs+
 kJ6V1VJN
 ycNLmIybHhuKE69G7yxjN9Ik541yyRqJkW0OnGNZ2OOm6utNryKmBZ0WbDOj3i520Nfwa03es/n42oWmc9V1uioVA56vtSRJBMFrgtgNwFqq6BFTfgOSNQcEBAtK+MOb+vJ4bgOacupFcFmXyl5gQ+OJh++c868rR3QCkH72eGshy3wMF/A8Kgj/dBUXbNeg0X91qG/j5z89NuIIsAl3hZlskgZjmfq3RT/zCi7Ho2fOMlpnt9zAXAUf9dxHKoxmF/WLMnhI52KaOV23/3O2hrQBBod9jRxqJQKlQDpuO8UhamiSfvHkvWzUo+mL5CXmVrnOenls7FeKlesjvSYsXr5jY7zBsXDNLEISeHO03BjRwm7/Vk9+9LjpkpEdK2xMyvT+ajsz2V+1Q3vZPCKS0IPXZPw3G9LGVXlSYXEmrPvUGcr0bto7CrLHgV7fqvdQe29YF3K1soN18mVzqk125dlRjv7hHdXka7slGYu+MHF2ZnnxWTJUVNG/CROdsNDXbEzClj5lKO0u+U0f+4NX8NeWT836yZkm1ZN8mzIK/kZ5AQiJFvbqn7ZHvddC7Y9Zmnv2CTDB1mIsvmIoP5IGjSVvjE66djVQJM/B2YX4KHL7c7p4UKdOjCHqAzq7uSVONQyTAo94XVqR2tlqeRlh4BVACdjw7xUgvIvN6FYFtejQseH7T0wjIhPrW0iBWOmOzF+9g9+RfY289HGyTTgMhxba4uCIID1CBAzZUdgaY7uxdp2c+jg/iASDlo84k6bImuzGynreHO8DPGpQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mukesh,

Mukesh Pilaniya writes:
>I hadn't checked your other patch at the time. Feel free to use
>Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

Thanks for the review!

We may also want to hold to see what people think about my other patch [0].
It makes for_each_free_mem_range() only walk memory that memblock itself
can allocate, so it fixes this for everything that uses the walk rather
than only for memtest, and then memtest.c doesn't need to know about KHO at
all.

If we go that way then this patch isn't needed, so I think it should wait
until Mike has said which way to go.

The two do behave differently for users, but not in a way that matters too
much: with this patch memtest= is skipped on a KHO boot and with the other
it still runs, but it only tests the KHO bootmem.

Thanks!

Chris

[0]: https://lore.kernel.org/r/21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name

