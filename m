Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8826606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 06:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fa7v7LVG
Received: by kanga.kvack.org (Postfix)
	id 840C96B05D8; Fri, 18 Dec 2026 01:41:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8192C6B05DA; Fri, 18 Dec 2026 01:41:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 706D56B05DE; Fri, 18 Dec 2026 01:41:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4DBFC6B05D8
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:41:50 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C96AE405D3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:41:49 +0000 (UTC)
X-FDA: 85556158338.09.FB9315D
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	by imf29.hostedemail.com (Postfix) with ESMTP id 0F3A9120005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:41:47 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fa7v7LVG;
	spf=pass (imf29.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797576108;
	b=AQvh1py1VXUmwuKE/s9eIuOx1qdyBQ6OKfqIdBol0p8OZl65laxooMLYtSiqDPbCIwjnPU
	gYw281XtatMHJbjxEXiWXe4YVEDETnkrjd2zTvrI4qF6jhhXKTXaQRcO1kx9Sm+y4sn88F
	fLww4mRObxx1sKuDjSJhrIbXeYjRTHA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797576108;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mm6kqgyOzkTtsRZgWdLK6iE+xSuqyqtTniE1v1RVJh0=;
	b=7pq6YKXUzy7+UXmHUSFaRdqTx2TyUGa1F6TBPHydZE/0k2DWf2eMOVCHDXPq9aNiJRrNgb
	C31+rZWWUvuM7pUrflBy7GJFtT7PpbiKzwNAIRXhhYU8WWKBqnlo2Yk8KBPimrI+ykYSHa
	ySgAwDVnysjDa16/vvzLnXaR0YdMNsY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fa7v7LVG;
	spf=pass (imf29.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7c62a4bcdso3931787b3.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576107; x=1798180907; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mm6kqgyOzkTtsRZgWdLK6iE+xSuqyqtTniE1v1RVJh0=;
        b=fa7v7LVGei2RFUDptaAAqXDfjgtQxTFqzQDCaZ0vND1jS2xA9L1VDKl9eLzMxusqCb
         l6zCS/tes9lgEZuwPBFRRqOn9ge6bPzesdif1oTE87AzqfP4KK4D5PbcOK7KbzWtOw75
         gqCEiWCM+yTluqtCTjkmSBHTNVPTa7NLYTQ2Ny/AAWcI12jGnZIlcS2iuc72LSMJ41TY
         JwkXl3+FKeMy6AwYoOf75LUfgs8VYWc/Xfmide0P33z/W9AlSNPQMNdHCALqrPnR3QYb
         loIoUBFh4CJ5DjWcUQjbMqb73+WPt+qQ+OouvLglfAwIzix5XUgMTwcbxN0AnLG6SZKS
         37yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576107; x=1798180907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mm6kqgyOzkTtsRZgWdLK6iE+xSuqyqtTniE1v1RVJh0=;
        b=21OK46ehOPe7k0AmSq1pYIhnBi+B0a5KymbZySNEzzInLUIM+UyNtneYjg7IAk+ql6
         0r/KQafPt6jwjTQh7K+zzmnZa4ts2tS5/BDw9FVoBrw6kemIl+4NCbB2R0z++OXo8z7G
         Ww24D82zByN6Rh/iSN3m27qs5laj0tc4eTnMxkJg2kLCR5EpurF+OaW1LfEd862/caMy
         plp52K2ZuweSI8zrmbt8mPSPh/kksoBxoYR9j2PEUGwmI2a64oYPyEcF7TIUAMoJk8JL
         WmXH06l4WYybQzHux1FGdgXverf7iQQVCYiPe9gSsJsAzl/GZBlfBBUVgkgk6qD4HkPM
         mG/g==
X-Forwarded-Encrypted: i=1; AL+hErFNI9puXYKrYD4dyzhWPM7B1uyKI5NbnoDd2zynnwaHajGIlhsTLav2i8p90EoZd/uX8S41Z19zmA==@kvack.org
X-Gm-Message-State: AB4q+uGjtNE2Cem4i/6+c+laWdJt4aMhFrlHzi7jvWLcgeHvekr81I9S
	M62SLyc1MuHkJjlNbe5GPArvH3tHxIztCO3iY+rG6z1/G5HaH2wazNU=
X-Gm-Gg: AZFdTZcZG3TielSnwDj+xdQmLkpnCIVPSzPe5kdqS1v+qNVV0USorXIQIF6jxcBATgy
	Sn1Z/yrr6VbgLtwtEoFSV4oJdJM4fA8ERYALB3B2FFzOPeBhzbEzYVFGdWYHpNQadOMb9/t7sMy
	0T440/S4QmXp/656f9Dtw8ls8AKT/H9lhtx5Dcz3RKThu29XYikXooNeDEeXRXSubW0YjWUBlbV
	HMVJihC0U25XKAtE6rjUwPqx/tJM7sZ0jCl8YP1Drn0HxUEJpLpJ+8RDKgX0grVo2lyIUPCY+q2
	L6rFwsFHL7Vid/I4X+Snu56OGuvQaAVyljaE8BGdnCTEWrehoysZHw2CFuPyxxB0E69ijLqiPWK
	OrYdvfljlamEmAjoxacz7TLNUi4816S7Hp5keUxmvaS+vwSKEjgqQv7AHAz0btXKHrls0/ms3C1
	TLfgMIZaSc0lQ2zJrBZjYxGLYNJ910TPARblwClUOAl/rXQql301GOWRofZ/yCbqAYbT6fw3Vaf
	SjYsahI8V0FhGqC7K0eSs5hYqkktxjKrvtMEfe46JMjEi5acwC99LROzP6w84relLOO6EdkGj3m
	kW/NswevwaBBxtH2dKykPzp7sdYlQ5gw8MIObuuinbnumsSS8eyz2j/p+hqlMEEP4JWiKPp8SM1
	0KvWKProgs1uTEaI2GQ==
X-Received: by 2002:a05:690c:1e:b0:8b3:be52:9836 with SMTP id 00721157ae682-8b7d8a0b081mr19431207b3.54.1797576107195;
        Thu, 17 Dec 2026 22:41:47 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433958sm49789557b3.11.2026.12.17.22.41.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:46 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 4/4] mm/damon: add KUnit tests for report rejection and queue behavior
Date: Thu, 17 Dec 2026 22:41:44 -0800
Message-ID: <20261218064144.52697-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218023731.183145-1-sj@kernel.org>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com> <20261217205845.42772-5-ravis.opensrc@gmail.com> <20261218023731.183145-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: nodip4cfn5bwypnz3detd8zr57py9qzb
X-Rspam-User:
X-Rspamd-Queue-Id: 0F3A9120005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797576107-638116
X-HE-Meta: U2FsdGVkX1/+LldqTfZu1nr9Ml6FlQ37Ya0KwbSpPRv+NoGLlM91vQz5ulzhCplGmpDAnAQOCVUt1O+dY6UI58IBYwQLBv2aL2oke1toCaI3Y1XNn6Z5wCkeA5bplZE0EvymLoonpfhvjLayAmyZLkJEmMjE4+W5AVxhHO+idZO35kVFvtXoUwaMuflPyzgFerMKa81gWiGO5nlGNEOEkMq2Qq7CbK2J0UeGuOi2Dd4iUqIAvG24vnOkKEn4nYObOEwTAfqNpA3T3qlMjLwPt6HOLVVEvfkGrcX8aeVX4RYTFO3qnjDe47cr8uRfssnFmmhKGRFvNWBLFtg/A/gWg/HYIfFuF3lB3BL+ZqoAUzTE7HS7guEQk1pKjuWx/dgo6qWRRAKFfJtMrQjdp1qM7vA4sz9j85A+gbw+hCwmjDk+gZ35nHhmA8wc0dzdeKSiC7oxMvAMf6xTV4ZhOYw4cNwqkM/nj3iLZwZ9SVSNW3ljAQmtGdJ+aaf9/cM7vGrEOJBevPwiHSjZoZAsBOUqlwQMsDncdWrDWugsTPdQDu/frkTxYrr/9t0qCa3qInmgZpXIYIyEj1f1yMmH3jFpzVHUjnyQaYD2VFAG+l0oauNeWyqBIYSrxmlzzCbQUXQ6QdddAuOu4Vn78Fi+hZmjNpyFtQ5LUuFGn/Ezv/YQuxiVtRMeT90C5AByXQDASsAY/sWuBzxqrLIXTxQLWSkyWkW1y2EArFHwSyWHYM6+5Nm+hyL1oFYGAdEWZCJdkuKbylSCUxmXTTOAhtGtOPdxFNjw3kq73MD5/7BZGLgerJrqlcvArrCrxr1T1BByS5O3FYq2yZU92TIkOvCoCfKAefZubBEVeibzbcTFVaohsAVFefRAJy8w38vhv4TWZ3QfyfE9T0q9LykH0S2xjCdSUdhQyY20cs6X6gWHz4EL3f5SGLwMb13LcgvlpEY+wrAuy49MeqenrKDHulqTbZJ
 ro7BQkcO
 eG9Wbjff/UVaLyCqDoAa3KB+JuTywEQPyj/aAh339KKpRVAZephlZLX3z7PxoHbNZCKziLh9c+FGJP99INo/LDbHA22N8IDBVVX9BtGznA4j+mGzooGMOsvNQhRW6vDHSI1IazvamoOrXEZhvqZYWPeYmxfO6MsWTUZXXaaDRajEyhDFbsiAdBqGQCE643pWEfjmRCe9MrpIVzLr2MQN48v1Lm0fVfZ60vB1KtwdXe+l+y6VgmxT4zzO+dE59wq5KNTSq8BSltzYQBmO24eY7IzmGt4Yi3ovSGGmklA/1Sq6QVDa0yYCcfR9O1CMMnVLUpvIRKp9bN3RvYnRLiN7uMLr0RIZJlSD5u/oVjd5c0m0W/H82sBbdV6UzoskW/TXbQMUdhr40WkecaJJAsrN/65fVwz31l5kpIgCeBW1Ugko2gbNSWyd0Kqg6QndMHJLStTv8jRfGmwwU2J4BQjzBI/09J+vLBBLjZtGqwfbd7B5IRBUPfCWL3+TyLYO6JOUeS6EL2/s2R/5nZF2TkKCPNP37rdu77TSON/H3Lusfh+x2UT8x03qvQw5eprtrGwvk4GtYlM7Q8t1imtvcXWtyzDLa47i8p5ywh8vYy8uA8edcF9wnbYjT532qQP7461zWO5iScyb2MuQEImfoQSxIk9brzF2zjNAqqdfCUOfQgcCqR4VqaV6NDQwvftW40uX7991HuquIPnP3SpGu3FI5IvdB48CrUm8SK2uV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for the review. As mentioned in my replies to patches 1
and 2, I will drop those patches, and trim the nr_dropped and
range-rejection KUnit tests accordingly, keeping the
queue-behavior tests including the held-lock -EBUSY check. I will
also take better care with the indentation and use plain tab
indentation in v2.

Ravi

