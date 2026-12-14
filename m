Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFDDA606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLtBFpVE
Received: by kanga.kvack.org (Postfix)
	id C7BF86B05C8; Mon, 14 Dec 2026 13:27:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C53A76B05C9; Mon, 14 Dec 2026 13:27:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B6A616B05CA; Mon, 14 Dec 2026 13:27:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8E90F6B05C8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:27:14 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 182B0403DB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:27:14 +0000 (UTC)
X-FDA: 85543420788.26.4DF6029
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	by imf28.hostedemail.com (Postfix) with ESMTP id 2E884C0019
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:27:11 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jLtBFpVE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.201 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272832;
	b=XfBwgqJTXukK+mf8/VZhyXCgNYweU/lpuJE7QBd62qARr4fQuZed9JN4rARhnf6gzp+S87
	Rgjv+uORqbS4cWyCQh8tWBF2PJvyoHfgiYygm1fenht4V1uvMiwdTdjj+ySXXjbCO+/hYz
	KdiMMdYYF7z0FOlgBOo3FOgGPIVGMf0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272832;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GAaVvGsrz6JhXL/aWmQv/7kvAtOgTEEu6IuX7gtGZq4=;
	b=aSKJVKGCkQU40ltmRPdJqHvF6NCRy/vHSrA+KzJciY5IKp99iSaYcijpiDea9FnjuuGc8B
	FEq5F2yhFGB9DviMwzcUGXix0NXc9QeyMadfok+sq8nAZHq9ALSI/244qf9ptIdkJk3JYa
	iYGr4frj6FZt3VDs8rsFphBwFXRm9Ho=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jLtBFpVE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.201 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b9caefc1so536570a12.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272831; x=1797877631; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GAaVvGsrz6JhXL/aWmQv/7kvAtOgTEEu6IuX7gtGZq4=;
        b=jLtBFpVE8rZZYAK9hxk9Ww5y5/KMBQO6UUy/Gc56xZNEqUV9jbSproxU2UVhlvMR63
         +Acw6xb0X0qP+OAxc66Zt5fOZhSN3EUj1RLl3EfYpT5ATAZhdg5sjIDVXV+oOTDIfaPE
         z7hAKirWet6Y/qLmNXpd/NiQrbrew4Ok12LSqRKPUO5OUONud4Bgq/aI2KQSlkxxMcTh
         QzEwe+RKzeJhpyy50EbiBp83fhWLUa1cin2ALia8ibHYwCFxWM1pvsdgIPStDAQSznk/
         /5vk0aOtPro8SYONKKf/aW/9/7s1/WAtt/D+ktb3oH9R9U5oxKdkCVkRwJROXNc4NR2t
         mtIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272831; x=1797877631;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAaVvGsrz6JhXL/aWmQv/7kvAtOgTEEu6IuX7gtGZq4=;
        b=dBfgzKC9X3+K0xkPjZ5mrRDa/kuJ5P86r09xL1kyBplmbTG705+vvqoD41pwtaec/+
         OB+aD5R/GuKQmMrND5EyX6mtTvVEzP+I1ZmQBdV/uEZb3+F0m2r67BbmugoLbbzksi6d
         p3V+UiIIigikVGRXi0A97tl/A1iT4eshY5fox1xUS8nVpdL1FsRDz3z4A74Wktit4O7n
         B9Bv17Rjr840fSZrIGq9eimde176pq8Ck6BJglGq0YYlqtO7MeKJjj938IxR6HRzSvZU
         Ou/eWKjKfRUoyl/wsj2+liuls/zqCarINlzA4UMgkhAPIsdxZH/3e53La8zAaWA8hAcy
         vl4A==
X-Forwarded-Encrypted: i=1; AL+hErEUemSQgOMxvRWGGWRFHj3gdUxsgI2sszH9vK7mWa/l6DnQW7K84gZA1g95Z7DT7KWLviw2nl8+xw==@kvack.org
X-Gm-Message-State: APuU4Z8+bcrkUZElDmT2kq9zk7JkRrzsdud3E28ZTXHUceBeUJ4exK4t
	bxyQxa6ElZaIDVLnQJcTZFLrXadg5pUkL8mmzc/srUuMN1bH/hc0VoOV
X-Gm-Gg: AZFdTZfbkQkrh0RpguQjEd4UqD5GT+QsxzA1Cf10/8/WjubS5Q1/H2+CVYpjKTY/b1J
	0gNTfgFaDij6C8fknenIKSmLcy/w+sOj3fF5Xs6sQw14g4qVa9yMzH915/2I1zJb5ABFuz0T6cw
	V/Ii7rABxOQIPkKqsWO/CWab0ZPniSrQhA4OZJNM2BCvEhzrWLcVW2VspajbHK9X/1vrWycGPR1
	4YVPcE0/wgecXH0MEFp6cYmQEYzVnoQWrSt1XgZTd3FcWDIcYEOwxdHd8RNErV5OMnk8ek43DwH
	inbMYVOtjzkxdQKCDj/J15Qbevs89pJk80uc1xAdKNQNjQ8R9yv4CYNUkejgBaPGLeBTHFKshyc
	yNNRPxbVAznqvTiBjki66IU/8QrdFUOkpOn9jKky9cFG0dCWUY+m7MmIcNTNOuGRzs+TbLqCmJI
	qWZxschX97n7Rb14ilV/LxEb1i3D6XtwKeEk/FDobHP22+qTkyS1IAoqId1wd/O60vPeMCBWSQW
	NAP+tjvj0kPE4OzvD9NPgifFG7ppOjxS3Qvbqb4ZGj9EtXzsRtkByRIZIKSGzk07H9R+FQlB3Me
	E9jTd2w4WT8H9p9DJyd+eUsF5QfUdeUUcmZ4OJRDmYJMyI91GjO8Ww8U4vKEY7S8hpW2u1lirIl
	LXCvvCg4hNE1xJZPJVE7t/CfYmxTxXpnk/gd7GgC7xgY4/OQViajn7MPIyLvZpw==
X-Received: by 2002:a05:6a21:8216:b0:425:f153:f9f4 with SMTP id adf61e73a8af0-425f1540ae0mr2150867637.92.1797272830855;
        Mon, 14 Dec 2026 10:27:10 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/3] mm/damon/tests/core-kunit: drop
 apply_scheme()-internal filter tests
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:21:35 +1100
Message-Id: <179727249513.36.14550889476002583128.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Brendan Higgins <brendan.higgins@linux.dev>, damon@lists.linux.dev, 
 David Gow <davidgow@davidgow.net>, 
 Donggeun Yoo <donggeunyoo.kernel@gmail.com>, 
 Jaeyeon Lee <jaeyeon.lee.dev@gmail.com>, 
 Jason Angelov <jasonangelov@ucla.edu>, 
 Jiayuan Chen <jiayuan.chen@shopee.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, kunit-dev@googlegroups.com, 
 Kunwu Chan <kunwu.chan@gmail.com>, Lian Wang <lianux.mm@gmail.com>, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 Mattathias Pinchover <mattathias.pinchover@uber.com>, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shu Anzai <shu17az@gmail.com>
In-Reply-To: <20261204234637.93274-2-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
 <20261204234637.93274-2-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2E884C0019
X-Stat-Signature: mi1qgpy9oizwbd3qh6s4qmw5d3nff6pg
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797272831-32417
X-HE-Meta: U2FsdGVkX185A+u63w+o7mvtSnXYK0jtH/dUodYGePz9kGZXXj6liwZB558sBZjViFfa7iT7VjERNlZzrg27t554CUyoPOWCWER6XsqRJII1VfbGBNCp3Z0pKXOPHaEwsIqWIXBDXaRZWwi33RueNMFArz8Yzj0KRWjFvZG1mCQ+PvyyRGRhWJAoKHxvN3kIt6moz9/KyVHevjP7JfXHKoiLKAlrsggGlwlXG79CAa4lekzlfEkwvWqThLVYpPy3GCLSs/Pu70l1FjyLcj0Qv+/n5Su5FC2c8xsD7IASFt4TH8IyhH4ZZGBflGZPQSEtmMsV6EykEWtYZNavlwH+pER1ryJIoj3pBbr7cZVna11uG/4scPPhWA7B6e+HRKjFOiTp1Xe5/3WQXwrKrIxX7qcrR8SgFPWSPFnTuVHqAH9a4hVJe/KcuwJCNDBDvkvLBeiTzg+Hupav1UtnYHt5ji87/vI7rOTxIQmxoNdS8TxZTQUa6Cl9iSxJ68eCOvoSCEzEBlCj8E9jDhLjzo3rH5xKnIukgK4ZHG4o2/yBOFGy12mCYaVqApYIedsL/Iuf/TzW6jfv3LxC7LSGvVgrpTpa+7J9tQNjG+jnlky36s4jc8TuUp+ex5rjm41TI9ySYYQGxcsn/VcXfLjsixAIXgTap1wKk+q6dOa6fozAVaCVqYbdKJJmrote1JBkD808LGteRcLK8FnZS40Rbw3E5oLxxjogKXMWhr+SeUm1uvMsxeMcOErL4syrxhcpo1LUlp/CmUjY5c1REnm9k47aEi+6Of05pzePCwBQpfOdV1rmKt0eSbNfsifZe/sd9ggZ2PtzpPiEjBSyjLR7m36cukeR4UlJoKbudfMkr1ycKTuO8n+Amh7La38A3LTUkOhAwnHTmElUsmq1RrrCI/w6S80xvWBmr0hnSvQ+a3bq/Ww7ixniJxG0762fKzfJqazctZFbOyJiMQuRkgwTtk1
 vognwnfY
 ovEC79QqaHLsSZveQa0OUOdKjm/3FPTsWwFxIrQRN06OrDTuqF0DbuVclSVP7Z9b6Na98g04ldfO/fAmBUZW7h3TbBdO0qhl68AMj7/O0JHU7hVP6QK49y07inbcaXeNlR66Lgn6Igq7ad8pwVMOIo+L6XR7JWPTxTy5rzHkbpXkVcHnrVcMiy1TqdJsBWmE6WI57EeLsvjQXlUu3MRrvbPcz+A413YfVV9774Or1jQ5Yz3rl/WVbf5l6xpcENHc2n6t6GbGON3byr5Slc5GARkk0v/aThJ30hh+qkRuK15WpjZAdAl2OoRDfuXQjZtMgzJ1utW/T18oeogXYMKFM8hPtV6yMWu40MGOTusKFwdWlsOXoymdbiHZJUyeEn5/mjOSjKzjoqkLXo7aTyXH1DpQjzUOD/4/+7lPRv+4nHvzujugHvs9xocwx6fU51aGZ0YPfVhSzeOwc6qqNyO/MUQgoR+W5P+vdKsvMCr8V1jWZVCyGG8M6IaIreWCuOjf89fcuW82UcH55lwhSHli325MezcGmbrQQpr+XuqvumFjEMAOCpDe8unEEy/iPM3jBb4T4nq/H8ZtuOytlI3fzaFQhcQhzA7g4iCDjsxiII2tFxKub34Iakn67AdQ9p3/A/yQbYLp3gIdzLwbyavY2AbJp28l9oKZS8Ey6JGrBQqIKUynNe9TDFIq0HFwavVohAU8HyzOoaF5BLu58N/zZz6iSzhDZiL1Fp7hCOAqTn45WJMSjBWErpG68KS4LPGPGroZdb+Ovzt0Pug0AQneu/uMKtlS0gN/9L7lAwbMzJJlTdk+luYBJ9BoK8g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Fri, 04 Dec 2026 15:46:33 -0800 SJ Park wrote:

> Those are testing core filter functionality in damos_apply_scheme(),
> only because the filters are applied in damos_apply_scheme().

Makes sense to me. Glad to add more cases :)

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

