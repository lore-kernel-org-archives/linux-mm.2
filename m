Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9ECD606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UmirFs7P
Received: by kanga.kvack.org (Postfix)
	id 9BBDE6B05B2; Thu,  3 Dec 2026 12:40:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 992C96B05B4; Thu,  3 Dec 2026 12:40:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D7296B05B2; Thu,  3 Dec 2026 12:40:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 63B9F6B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:40:46 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F21B5C0363
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:40:45 +0000 (UTC)
X-FDA: 85503386850.11.567B7C4
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	by imf14.hostedemail.com (Postfix) with ESMTP id 194F6100015
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:40:43 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UmirFs7P;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.132 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796319644;
	b=tYrvPQU/rTPJfi3cY22CBgJWCd7lIgLExK9FbdWl6CXSvLyex8uhmqUfwSbf7nidzKqWhe
	JR9wFP9nG5iGpcY+wpzhBZnanhfyAvyEgZw99VXM0nRRfDdS0BMvFU1evoTrp4zo9IdONT
	xqOun3khlNX44jZr5uHri972UB5baVY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796319644;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PYybLmgGkrVKv+5ZzoN1XAbZrJXNzLxN/GGoqvBc/rg=;
	b=V3+2s2B2g+4b3x0i5QCvj1ty71o+Lq44bR79oO02AN/HTNaQlO/odeIawCNHuzAf9o0ola
	RoRpBpp+la6f95Ims1LqnJkiHzgcqa3AOC/gTeTESrlIgChQLbKHlCfU5HfftFFbgWs64v
	AjEYQE9LEfDtQqsSRnRA5J27LE6XH6Q=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UmirFs7P;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.132 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso1303125ad.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 09:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319643; x=1796924443; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PYybLmgGkrVKv+5ZzoN1XAbZrJXNzLxN/GGoqvBc/rg=;
        b=UmirFs7PWTzxhzweJvfmXW2ESO/3ypc7Vt+8FMHEb2PSFLUeTwyC94LaQ4g1wTHvhE
         FBFMn6GfXASXHRYH7TaIl6XDAcJuAVdDajaddTV5YLc65weMGZA4IvdL63wBvl6T0cCX
         4xc8Q5O9c5XsrTLhjq7B2BbJrhH+ZMgMy5cMZlnoqOVGvbgDhkIimOfgnMoQtYLNNF3/
         4j5Gve07T4hCRhy2I4URQrL7Nt9Dntv33jDWZHY5ZXEGc4AtlYS60w2OCHppl0Hj5q16
         wa+adFbDdBz+8zFObEUIdp5c9r3MMV1wWuQbBV8lx+l6eUtGgehv65fFR3V6RgB4B+3E
         lX/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319643; x=1796924443;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PYybLmgGkrVKv+5ZzoN1XAbZrJXNzLxN/GGoqvBc/rg=;
        b=Wq83c/a5W39/3hdubchXgZb5FHBoqGf8mbtrXVrqaftuKG72jOMlGZ2UoxnA5TCxvi
         nh1zgb3ziPwaaM5JtBrVvA/3ioscq8bUSwvCUHxUIO9T9tEslXMydKg/PRZtBl60ZT+F
         krOzT0VI8sTUAdBRf8NYx+pjFJG5swxL+vzu47xMT3e9e2G/411+GfrTrILE8EplrLxt
         3HrEQv1iBMXUoX2ehK2N0DLefqJ/3zS9bwhsN2bsInyWMWyXWmpcWSGPlOMqtce5w6a9
         u9KDe4tO3NIUlLaP0K/cao/WklS1WS2o4zVgZL6hscjFuJm01m9KQaYQPnDAgLeNulK+
         2wXQ==
X-Forwarded-Encrypted: i=1; AL+hErG/8Z68xhWH6P2FwZTdWnFPIjwNYYXUOVn10iFxBbpXv/bjKF0OSIAWuWdKZ4OpUqkxlFrWzENfrA==@kvack.org
X-Gm-Message-State: APuU4Z+mMzR8ggSNh0Py4KgHW1Q11sS69g2O5TGgrT2vVYSM7zaIVcPB
	PFtur+8MerW+yMm0k2QV6ODJiJ/lRFnd0/WbkYpyib8ltMhCf83aNxDq
X-Gm-Gg: AZFdTZcwLAG0v4EF3ikJ6wbImoBhRXKusZpu5t+jnAc0F/iJIkP5R501TodblyiKT3/
	TqWSsGcht29whql7vbgPnruh0c3qi8vyDYNpKt5IO+b2F0yVBLbkZUl0xxGPi5I9xRBx+Zsq7aU
	8ywrxuEGnjHCeywVxlJ9U2O4c9JcvUA51YXmQhV+jWjmIIyj339oJevIqywhzohoeQo7Ww1Sbt+
	ENbKJSoENGwEX9D0LVQNyuVdV5LfgG7KiL7Ms8tWhx1ZsKgK063sXNl71Ole/iWjwWq6/GIrrWB
	5qUtgx3xZyOq+HZdpoUoLmQ6yQkOrQ4uTTKrYlLZIE0Hfw/GOjjSSRBzqUX6IlvlyG/j4uH7xgH
	GAh8uyvLCWJsb4CJUH6K53ho2g+hubtuST6s0JIg4twJeN9nUxzpFMLQy8nHNrtRmNBQi27imFA
	C1v+2ZJtChnGEj52IVclrY7Y5fuEb4l/f6G6EUXk4GVZUdSMno4hHhQ3IfkVh1lghpwRfCG1E4d
	Cjj4DN//zX5Rbho/m2JfUpbEQF6ErO9hVWRuTRWJl1AMAJ3bA+EktlKMpfWuzZaCdoFeRSSLwTs
	V9jXz0w7SKPwx9xRx/NF+oHASbLPzJ5+jPlMuDgYimVwhu3sl65wBdQ+LWHEeu9GegWCekEJcq/
	b8mrb3E/pQdtfOaosk5n9wAYd4qTU3/aDThTFOk8LNy3wSOwaaRzeQrr47F4w2Gg=
X-Received: by 2002:a05:6a20:244d:b0:40c:7504:b73 with SMTP id adf61e73a8af0-40c7504a1a7mr25478180637.66.1796319642631;
        Thu, 03 Dec 2026 09:40:42 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e456a7sm24258420b3a.29.2026.12.03.09.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:40:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm/damon/paddr: prevent address wrap in action walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 04 Dec 2026 04:38:23 +1100
Message-Id: <179631950347.120748.13154279814127682244.b4-reply@b4>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 SJ Park <sj@kernel.org>, Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <179614474316.1073623.13833808548597202010@skku.edu>
References: <179614474316.1073623.13833808548597202010@skku.edu>
X-Mailer: b4 0.16.0
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Stat-Signature: mgepmjd611tw9zk7a1sny331cg9f9cr4
X-Rspam-User:
X-Rspamd-Queue-Id: 194F6100015
X-HE-Tag: 1796319643-283132
X-HE-Meta: U2FsdGVkX18e445zYvS49C84XOZlTNw9k4JmerHZaP+FQ88DCU8e09I88d/vQy5u49igYM8Rc2tXydbxB+YgWN9eUrAm4kf4WxLDAI+lnsBRLs7AkM2JeNsD+EPL4WnvNSJWVa2znhDJLVp8ZQ6cVgzC3vHEn7C9UPDiV6FoLl1CsLON+rLj5rY+E13ymSK3RpuwRzG6mN/7ogKewIHFvWoZDIuAlj5baLb64jyKQjjnrgGOPm/5S26XkHhpuhsDz3O5mrPXyYS5Q2d8yGO7dNtC41MD/rICvV8DxWTUEt9QdTActSgB04CQPTETrlC1LDm9ltsyR+opthYQ7dp1/Gn7Wcb+FVGj5C/wDKbEVlciegOTeGAmAtDtBLjRG9yJdJlRV911tis1TLhIx15eZhRMyUnC+XNwFBj3cDSBh3k0LmODDgWKmHYVm+WnAFkqNZnFQr/VC4hU73nkyRXF8vQce4qBH5Xh+rAHb2x2jL8VMqCZj2wkcP1akhIcGpXH3sDApB1ObLqEc0SWplOQD6ZrUIzdzYP3MvIlszPn8MqTe1Fi3zL4qbFOPd8QrAnUXExAK43xWj4CPL/5sEQv3MUglwD0yU1Q/WnTY63qElkvC28xkqzeRauwkS22rJizAQuoIzUG9V/Al4Umg8aQXJ8lQO+SWggs4Yo4Sb8DomsXHqm4qtSjNkLECExBrVzXoQxCQvvVBQ2IvlUrfHEPbGSisS1WQ0xptwtupx4063RAGOrcfPqc8v75jP8Tt0jhb0B/TWAYaFUeFHWtUfk2OoGnunkgalmuOQA+ETmY36UPtnh+eU6AUOVrIVWRD1ufP5ykFVWTG34xvDRCUSzkrmbGuYNZTX7I51rPlN4bjOhR2fiLykE4W45lk5R4DHRqtZLDeS5Z8SaN+pKme3rM4aj1OqVFUHZWgFaaOfx1Kib+flvrNDUpLWcZ5cKwpw95ukbL+dVaUegCsSuL9bG
 8c2do2qq
 bfgQY1Vl+PWW+o5qWsyx0YMClF4cX3YaG1NS1SE55fJnalKvxSVmKGayvcmKElCB4SIBMKLLTmxjRzZCJJ2qv/sBTwPZ1DdPMEew31TvHvomuRi6oBgs77qeKzIG2bcr2/bTRkM0lylgKf4q1pJSCptm8sj69hEroK7Gw3XY6OI1b1rRlvBjHwZ+GqNXUgZOP2ZPmE2Ko2Z/PdOZjlT9aYDZksBVIo/n6BltmSUzeEbzbujl9d+Kc8jixRSeNrXVQIKdN6JK0SSnXNBaauHdajPDK85IHuarFWqzu6AMvC5wRsc1zvgtxqcDYVqi79n/YCdjedBpupKEMPhBh2b8tBUgFhL+a7DxPMli7hSL1rbQ/4ierNi5lN4D4um/1hYWIIaOFxu/7VrhKkHUjuc8o44IFowlvzfdVJkdCtWKgXQCXcyX4vKyPLGpi28t6frUfDqN7HJiW3pRWjn4x0e71UZFzxtd0YXPcjcCe2SqF/KtkSyQyTH72Muj3hoZ0qS9G7kQh4zZn7ja0poIfJ7Wiq/79bMwv+p9khVOlf/03uszrU2pSWTGQ7ISDETFFK7cXp6k4F24MZUid12zAN4NcGv/bAufabRCgUYunyv5lTfPB4NR+CQ1WhCDgVgI7qV3I213A9GspVkdN3NPjoqGwNekmxJ9qpWiDE7nE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kyuwon,

On Fri, 04 Dec 2026 01:43:55 +0900 Kyuwon Cho wrote:

> A region whose converted end is near the maximum physical address can
> make that addition wrap to zero.

This looks hard to trigger, but the consequences could be pretty serious.
The code change itself looks good to me, and overall I think this fix is
worth having. SJ, what do you think?

Thanks,
Aveline Noir

