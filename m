Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22124606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwlMMqe5
Received: by kanga.kvack.org (Postfix)
	id 47E2D6B05B6; Sat,  5 Dec 2026 12:18:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 456486B05B7; Sat,  5 Dec 2026 12:18:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 392D76B05B8; Sat,  5 Dec 2026 12:18:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1F6796B05B6
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:18:20 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B26511605F1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:18:19 +0000 (UTC)
X-FDA: 85510587918.29.E4C122B
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	by imf12.hostedemail.com (Postfix) with ESMTP id CDC674000C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:18:17 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IwlMMqe5;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796491097;
	b=VqY0uhMSqLsb+RT/UycPxwgGjZE4eWY0cb5antcNC6IQ935cLzW8PQTdikkPWsH6tA2uJc
	1D73FbD0UecWwLdg2Qo4x6gMBeQ9x6Hn7qn2Z3DfEAtxJFeKWc4ChY9Ueu7u63yoJ0mDFe
	sSqMgTAiun1ERV/Mg7ymNzZhIW4gPns=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796491097;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l/Hj8+W6kzu5UxDPYxdApQjzOwK9Qafb14739A7NPbY=;
	b=FcvT/8qmVT+TMFvHu+0dtwYJjQ5l4ywiUdgq5/mNmlsDvFmHj4Jnxcn5enfoUb64Xbnjl/
	2TqdZcrIxvjUL7CYtwxSzqleas8xicFJSOKtkDSHXwUXyNU3kqhLXukGeyyO2c4Icrokvo
	xLY09SwmuP/kfxfWRvorPdKbOzWaOIo=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IwlMMqe5;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so6390875ad.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 09:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491097; x=1797095897; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l/Hj8+W6kzu5UxDPYxdApQjzOwK9Qafb14739A7NPbY=;
        b=IwlMMqe5sKVUQ1RToh5U2VZYXrG+71aYu0qeGnUJbXLY5eTx12nzFU36EYAt0KSjEo
         KPVIeT9IOW7yqmf+OW9SGHoxG6sBqDyty+QZdOOFf4qP0Sp1RprpIc4oiWQw09eSh4dZ
         xU7Tr5aqN2sIbWtLZukqSTCUDGHRSK8U7wvQ85Xjz/pSpqQUXT27XICs28FnyZbl64Ux
         dcIOLgMz/fwroBqsHJmMrX1TaQkDAvmvbUWf6vZvGqrBuWoCFfmUvS1BL0IIeZoJEVcq
         QGE4Or9DhVniFsog9ZOjHvcadbkuQG8WmMYLSV7JgfDoOAEziQxRQ2+21hcfSD5dv0Fh
         +HeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491097; x=1797095897;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l/Hj8+W6kzu5UxDPYxdApQjzOwK9Qafb14739A7NPbY=;
        b=mXHaofeM0SYVnCV2X+YJtiEHrmTO4RWlP3UeWyFydniVPKhvvsYNKm2SyDF9aDQMQv
         wYrNDdbODppgY8PgMghQnD5/WCtZzxP/cx+I9RDSVzwa0eSIsclpWYUu4S+pvfTE7g6u
         lX3BOmVdukNVoXg1USxDDoVGDg6beZz8BmVDZMPfO5CBRiVOufAzxFQyyv1bWnwZI0qy
         xHLmt0JvZcvI4A4/APGLZt+8eb2mQp1RSIiRYyRJFREdwWGATzf5BBPPWlE0asWHs9tb
         BLtyZwtS0+350uYm728kv5Lq3C5ZVvAsifOZzsMALCtbBdzNPrDAo012eYFxsJFynQxM
         TjPA==
X-Forwarded-Encrypted: i=1; AL+hErGvLwLbOP3UE9BKsz/m0M2V24WRVCS23ABEkucV92FkBfGQSxAarTlVTPyADeZ6isW7JFEQPvJ74w==@kvack.org
X-Gm-Message-State: AB4q+uH8S2qWBFWS/1xISkb8OIJ6aMRb883uJdUN715n747noCuPyNLJ
	3is8Z70dxPuobaQCZ67RT+i1b2xg7SAa/NYws1Y6clbjCnyd6b7rHXFn
X-Gm-Gg: AZFdTZdp57oPUqDgMhSjr/UMtRB5i/rnYLuZ1wo9f3jH0/KhCwzvFCbf5nfGTB8Q6Qs
	4SvyT0AAfLwLl2QEPCt9hdNGYup08qy37aI+qnVQCupL30Jw9llq3BvJgf04eEIdYTjC3vDzKw3
	4VWr0ho1msTvLRti+mGWl4RQZ0uWUzu/1DvxOD7vOYWCw2rGjKS3ENN1TK8byKzyP+wYozrk04e
	QjNLuqWOD9IuPeIwQ/gwYKtgoW7VZ86qBazQVaIbJZX6CYIp+aBpNOmR04MHaolxQQiAGBcOjEg
	MBo+qpM1Jw+rj22dvahaQYpib1u19lx+7MMDDVh5LGp5otDtkge8B5EYhCAhrA84CBxpEYNL/FM
	SoFbYgGkoyk3eqfekrwFAAXOO8B1XdGnorVeQfqGypMDShMr0ek240igkWulstY2dFET+eHKfvt
	97GsDh+FqhyYB7IhwHEA0vJpaOMIamNELFQEy18XdCCNmp3l1xzwkeqkISBUlIINLhGtR47q5OK
	7/g8+5wsRmWRYk9tUypNnw4ZACz9eqpAfRBJlSwo0SmrtCWc9b4ikm8E4M27oUEOZwdOdMBQ66o
	f2IuHidBMF57VVTuud26w2JZGd/UlMGtjHYKrldZEMisXSPV3LHAZHonlRA8aoPZTIOh/KX3TFm
	vGtVFSP9Oh9/r9xE7tcuzX64d4KJpyCJy+vdAlL7jCRKY3JAGFDB7RalEejWRBw==
X-Received: by 2002:a17:903:22c2:b0:2ef:e864:e102 with SMTP id d9443c01a7336-2f1b9ec75dfmr55512575ad.6.1796491096594;
        Sat, 05 Dec 2026 09:18:16 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fab9fsm28247945ad.15.2026.12.05.09.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:18:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 4/4] Docs/mm/damon/design: update for
 DAMON_FILTER_TYPE_ACTIVE
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 04:14:38 +1100
Message-Id: <179649087838.104722.13116699003234234587.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 Enze Li <lienze@kylinos.cn>, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261113051711.89274-5-sj@kernel.org>
References: <20261113051711.89274-1-sj@kernel.org>
 <20261113051711.89274-5-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Stat-Signature: 89dafbo4n5m7ahtgefngcesresihiqdm
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: CDC674000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796491097-595284
X-HE-Meta: U2FsdGVkX19IRCOEKieQS2TFt1WP9k9Ina8NXO6JId1Q15BzVINN792vwRmZnZ+oib17L2rnhIM86WkO3o1dEbvZZJZGUamMA9hs/hsPQDcsGRR+qahUuHrK1MuL02131hpBe/7dI5YFNeQARrtaxP+uwqiJ9+GrHlIzudN+LmWIpYnw9dMD73ml4gSuQ/9i6lDVorYL11ugEB9vhwZFV5jh/TVAsmYIa6kO6002hovcKdUwgmlEV6DUWJuIZzZZDLY1zhXzlx7SeErhMZt9XvmkH0I479Mrr7cyk140R0hMTnqDPaKq25N7Sz2n5i2D4GmzN1bbGvHh5ywdaN4xMdNKjN0QrEshRNyunFdZh/Xw8ZWPdDEtw++aKy4yPWXu5qw7AVkUOdZ2zen1kSXWPqCuJTXwcfyvtuMZK8XjZiX7PfHVXtFfHI1n+msszgMjQ0SvOMzbAs7iPZ2UWK09rIih/vMwumErO/69AwYX4Y+hfcs8Kwx4lLVeam41r3/Gm9tO1jt1ZgQVmpwzVKHUTwOGnQorthnGEdvsdwJZsVd6E8GXaWyPIxXZpBQ6nkuwRv6vaKEsOTth5ozYZdK0u30WJ2UexTJ0XL20qwdmuMQFRQhAQZonDt5LSSgvoo2zhPCefB2B08naDVcEhW3AWxrPt4mP8OVY6uaF8OmT5oR9lCdXP+4SmVfm3J9SVc8cj92ATP9/5GRnJRclzAf9kAj/nUQM60rtaI4FnpCqIrx/FUJBenKsqxpKhBWIpFXlupQGtV/qggyJZMAD5947hQvYvwdwd106ZGIPOAzJPDI3i6WlT7evNt2hk2eq6ITaa9jwpEOUVlKWbHo5WzolD6ZXUUoThepYyZFORHPJ1aTA86XX/UpUpzrfpPpS3gYsMRCGKkcoRpCXjfd8lgiCyjOF7pI5812ckSRCSkzUEeRfHV+HC+A7dQTsEoKcOuS/AZy9ai3UNVt5zjQs3tq
 E8rF5IXa
 zCWmucMSmkp5f3MQvC/EsJUaq3TUl1fItw4JVaxCFBYzTfZz0ZX7LCRyLtR/796MDwY2fiBn7iGUosHxvGVFSvihddutTsxycWUyX9X+dVdPVzyDNMAmLyQNR2Jsos7BBFWY/J72QL1lc0KS66a1dsLd6bOGkY02tIuf7gLwVisdE5ZEmrWcZ65a34/QBctj6bs+5TQtD0TjL96gP0qzc5c2VOAeYXG7QJlFs0WiragAAvEDg2JA4AUkLuK58fOJ6HJDaLqzsEf/mLZcDimve1VbopeK6AQUZqJdHe38EiN2VYD5VkazbdUzpje7mvIfSzDMGFPY4XqozYcBQ3w+TDG798TIL2qmQNd+IaX7pgGiBq3vx/1pQkzxoarJQhWsLpqTNCsV6i2SQOLTMqfbUJ3PelxOO49DW3Aydb1L41xfsH1untUWPLMdCzKUcoyF1KDvepobnFbk+bq35lK19sK53PtO0Kvk453Ff7DealHHHIt09flf8xVhXAuR2JcpK7VGn+p5DSMnhJmgD6RJIM15V4M0xm9EI/bCILhypX/FcMuTsUHu1woXI3UuvcSkAqr4K7ngLLfiJKRzrcAe/hGAdJS+9N6cADfY4aK06BcstSBW0mRR2/D6f1NBh7v7dZVn9z3LLv2aQdxerePAGXumExEAcNmzM3LkUGPWk+yxzNjNk4rDbVdCk7HLi5DX2Tk3meHRN53Yb0RBc7hupomjfmyCsGQ1Vvz6ZOs3QCokPciUCkbDrm2vBcupIh5okn1jH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Thu, 12 Nov 2026 21:17:10 -0800 SJ Park wrote:

> Update DAMON design document for the newly added LRU-activeness DAMON
> filter type.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

