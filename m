Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 217AA606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YHobGWvD
Received: by kanga.kvack.org (Postfix)
	id 43C7A6B05BC; Mon, 14 Dec 2026 13:25:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3EC606B05BD; Mon, 14 Dec 2026 13:25:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3041A6B05BE; Mon, 14 Dec 2026 13:25:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 094326B05BC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:25:54 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A2896A8DE9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:25:53 +0000 (UTC)
X-FDA: 85543417386.09.D6907FF
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	by imf11.hostedemail.com (Postfix) with ESMTP id C29BC4000D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:25:51 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YHobGWvD;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.200 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272751;
	b=b4Osxv1ZuHyj6SZFQ+Gy7W3S9/+2LqjKQFr3BRfTmWp2JdksqJybUmpXMg0TOc7ilB3YL3
	Mfis+NlKkz2WMqcy0lE3Xru++T4i/8qu+/jMejrQh7dNY2cdfBl/kG7xKr/O+Faf9vkXhA
	OlQyCPkNnz2u8wtCBl6eO+BbR3qdSoM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272751;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ogvxJjZVK+3Hmh9jju6i2EALX4oaahFMc8MbQmmA8VQ=;
	b=WgRhcSMc09KpoWMXsERvpkCkjDCpXqp6Lzdu6NFfi3+uxb7rne+f9avBPMs4HkvOasxZTU
	xcJltI5lknlvrzv8BH4MZytOF/glL/Kk4pDaUPM/KPeJOmTzIJdgyTIz4q6cYDU7Q90fM4
	5QX13dRb+I4PBMJNou09te1XLTrY3vA=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YHobGWvD;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.200 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1c94c0bdfso625085a12.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272751; x=1797877551; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ogvxJjZVK+3Hmh9jju6i2EALX4oaahFMc8MbQmmA8VQ=;
        b=YHobGWvDi8rhI0fCAM1QTUh7rW7fagmjpbuCXRggd2Wtsdom4QOsDxnZ72AHVVf3S5
         UgoKURHU/sGwiPOzycoOIXuht1KvZmQQl86snS4tOReV2ASeeblH2MIAGl2p2PZSzxQo
         UIyk5jGTReWZgpCmZA0ofCZaghILics0QEwvvIrBB9GbjC4uPuxaiguqkI4F6yRCTjqP
         NL+y4ApK4IwrLTjLaFS1WAaC1onLmA+mYCGHm9jvqyQk5g4jgx2W1RdIRqSbXePHCdKn
         slv7G3GFM+ukKeyqMfP80b3KfeWsMrbF23+L7t2BgCyNd1we7Tm/c3I+eWxaCMAJOOjV
         pWIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272751; x=1797877551;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ogvxJjZVK+3Hmh9jju6i2EALX4oaahFMc8MbQmmA8VQ=;
        b=yzKUUQEmycr7eDgNIRlAwDCE+SO9wszrQCH3m8Azxo5v/ksjhynO2QdGm+x7KiGg4r
         bh41bQ9pT8Js8P1iX1YhXMx1oQ/HQkxyaur+hizrn7GoJC3vb9rUETMugYAMFcav/tKc
         C/E3o3GQYh99b0vA3JoY9tKg0S8mClnyNhdm1Nr6CfchrCG8X5KkXJ6cAMAZMqdW/Fz8
         27Di4s0uSIgFWcdHLVMAWKt3SmdtuM/7BNO77Fxgu8Ypiv21S3kbEG4HF2bwP2WEyvCW
         Kllbl8lGaL7HWlJBuQQR0alGg8GCxW0pCvFPAaStnbHAqCva/fv6UpJPscJ1WZnAjUBa
         4PmA==
X-Forwarded-Encrypted: i=1; AL+hErHi5+F+cAn+ORe2gjtMdmeuDdn2M1IcBjHwIzzT8Yrqg5uzcfPkNBJxieUghayJrZisAwLlqmGUAA==@kvack.org
X-Gm-Message-State: APuU4Z9+4fNdwgNUxolSE/DKkd7EuM9kbrapyWo1az9yqLGCiHaM7i8Q
	uHhtcK6LuYWZQWNL0nqumQNPKKnyz5TG5DIsj6MojBg+v+CBQtSzTvv8
X-Gm-Gg: AZFdTZf8soglQzY2l62S6JGrIhQNSvCjz+Pwd4QagCxKF5mkE2isQEc7Lb7aYzJJ73Q
	j8WlzhHpL+4vWcsQpifq7YfugxwPT6kxBv6OF0o4M+q7Dm39w/hu6O72cW0r9wsKZtyOSekTk5D
	lkyB3eRI87OplxxiY8VU/Tqiu0xnLavz9rQDeJuPaw1chXSoKuyJrvPLINJ80TAP7Jo+pIRrxIA
	a4iRpfepdbCV9m0FRqw4B8K3eKfOnrTKdNYmJpDvob+RNqm3czhy+GYCB94kEpVJ/L9EyczmBU9
	Avz4Dq6RReAaJHP7Tu8ZBWkiZW/6XqX5eicbxUJ0f9id1bNkYjW8LUUoNfovCHSF70xQ+Os7BHL
	2IMQ3hsET8IqZ/ceV5y3C3X23GySrUpUVlerO0WRpAJVCc0rRBwjLmoX2qyqklRIt1PiDJW3W28
	7KDcoXHWVgdS/LMiEJ5zF0m7ldd/js/6JE+bJWNx1YtulVV+XMadlRApjtKlfaSjCzS6jUmgfu4
	hBC7qpreWUh9srscqWmYkdQlMubqq+9dwqJ9YUxMAskDvXv0Xs8+PbvLcOTPtBYzSw2kKhkk978
	5cZ/V8o0huOBYnZEFcZTFEL+puXWDHDHaNGZEGKRRJb6AgLa2JQhxIxruVbmdGJXu8sT9ldTaR2
	ad71tAL2XPUA8z5EhkLrCVNY2zwfeHKmGfu5ba7yd3w0ig72vfW18nJ0fZVwf9A==
X-Received: by 2002:a05:6a20:4305:b0:414:2f28:b381 with SMTP id adf61e73a8af0-422f3531eb9mr7297866637.12.1797272750511;
        Mon, 14 Dec 2026 10:25:50 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:25:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 2/5] mm/damon/core: fix 32-bit overflow in intervals
 score
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:21:34 +1100
Message-Id: <179727249415.23.11479759941981637929.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261214081643.3788770-3-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-3-liujinlong176@163.com>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: fknffsi4p7egr546iir5zzocgfjbtae4
X-Rspamd-Queue-Id: C29BC4000D
X-HE-Tag: 1797272751-467709
X-HE-Meta: U2FsdGVkX1+3AsXSvg0cRlqrcynXHl/NtkqNdCqeQJJWN8pfNBLIosyR2Vwng6hrKymDyR0BRlIFdkWm7DfhhgsEBp1+XmG9OppdkFT1VrpsFYDQbYeWwuomONOAbCEBRFpB5wRAKGXiolfB1nuVwtPOwAYRQbe9CAymrpmqPmBhEVNtPmnyG61phkOxQDN9F5ItHoBFkyS0kUXBiR1Qw2ulu8eEf39PgNfI8XVtriv3OecVt4BpP2HxVohsAc/ocDRL3wAyvYU3L4DlM4fl5/rfUdSefAIJlGIasOcnMAeVNX2b0dgM4wJVmHujKV5YNmBlgwvO1X/3D0AkBvpH8z1SqdLPxfkor0A1WZekurk15pFq+/nQ92+d91QNKKesRBo/ZEowc8FN3vF2ItfZkFkbklXqxWxDL30kOPLAMexpkD4o0LZSNIjKEzqf2Hz0Z/BK6n2HJ+EmxeGBj+WInCpoOliKPZvEq6RiRFGwvlejO5hCsd4BpcqYCRw8fLWtO3ym4CEjdqeznn7Me1cRFBkGhFUmxW0Y53TBkLV46Qliror4oz2Wk2yw2iIU1A6Y2rgM8GfMKVkWTa3nd0vnTk/sftfmHwJ5Zu6vHmLWS/bAg4h5GXE+1imGaTtLgRbP2DdyAhUGF/uQKjgsjBDyNQjyKlcRUs6LSSWj8bMxjacGq2p2U5hybLSS+GH2MB7/WxWb5mr3AVAGZ/P8+2Ab6TSOyV2J5bKqQ2/PnQYGr4nqiQDSDvfajlitoEOK6I9YOd1Keg/6azn228mb+G2mmItZp3XhFK7FkgcbfTjCqpvLmx51Bd/GyysQO7kXUqOSZQB7WVseoOvVebbKd2wGv8rEZljyl49BNQqJezpeFQJDfqn9wzjvVEcOrT36p+N2vnH10tm2GAR2c2j2F33vAqxbYxAXJTd03zLSX/jDsARTxFa4615ctcmBx1e62AjkJX+g6V7TUHZxGeqYpL9
 Zr8fXv0P
 FnT3rXNQsQmqi81v66NbC8d1N3YSzhCOAvqdq8B0Kz5nlYRaCG6uiqcBwHdz+o4eAqsR6DSySyJT/teEwyunpFfuLe2+uw9K5H4hKM+6J5zPaZ1HY82A919gPNbd6s8zppHZlzjqd2ypfEmeSEDuNeSvDHDPP/s+E0yov+vqmAvMC0P6UQ+HUvGRJwnai3OcoX9ar8UH57xvtsk6HLDKGNiApZlSod6X0AISjTnq8uOCLIh03s4kT3RY1m9BzIWcwrrthflt7/6UFOtnB0i+RQEX6Z9ItHSYyNOWJRd6E774j+m13xLFgtDGCKbMKm+VBHWeihuV13nHlYmRbOG5hcIMNbI7OW2iAxnZLLRdOxL1U1ptdm0liVtT3aMCZ+xEfBHb4iAWOoad4k+7wlMlHbWgrOtZByxrRZVRFo9AIMTz3tFb1/clNIBo6n6ubp53WrXbPjk5dn9NXIxXEOqXpfdQT5ObiRsq6DM5pv40u7yeG2317mCbHZvrW34TVj4bhWO1VFoyRakIXf0BoOmCiBlbEAXP2aWr6gwE5PDDBERBUjjFK7y1Rzt3dvGQ0BFaT/Pxog1XiM/hLpaE53u0UWhmvCuqr41pvMhmqS+1U3OTVS7tJqhxpDIVOtFo4Yyq73vjqSiovWS0DQwDunpA6EBCFUQ4HmjLqWVmbum5CB7cwHcaLMvw87Tf4i5ZTJ1WZkp/3Nqr4ReE520h8aiuyp4B36kmNCmAILQ64uljb7C3LLOc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi liujinlong,

On Mon, 14 Dec 2026 16:16:40 +0800 liujinlong176@163.com wrote:

> Accumulate in u64.  Calculate the target access events and the score in
> the way mult_frac() does, by splitting the division into the quotient
> and the remainder.

Looks good to me and willing to take the follow up :)

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

