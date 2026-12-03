Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C681606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmrZ81zP
Received: by kanga.kvack.org (Postfix)
	id 972696B05DC; Fri,  4 Dec 2026 02:03:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 923836B05DD; Fri,  4 Dec 2026 02:03:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 838F46B05DE; Fri,  4 Dec 2026 02:03:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 57D516B05DC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:03:46 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D3595120281
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:03:45 +0000 (UTC)
X-FDA: 85505410410.25.5414684
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0437080009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:03:43 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WmrZ81zP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796367824;
	b=l1muBLH1Nf+1w7P9KDVsA+APUJ6r2Vy6AxFAo/6Yzkb8OPLQcjESYzi72fv4RHSFoe+S4d
	hw0bqPDoPme1mmhmlzDY70NQ5GMNyUn+3CyzQvEPD6Zml7fP3DcK68mgBoCKea3ufD7c7N
	mI4r3Ra2ib5muc3/douAmddMCGltmGQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796367824;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=50KvONIMHBvyKrgUmpfVOVUPS2S+2VSgvO9Jm9X1+q4=;
	b=sxc/awYv28H1PKB9pAroJllFZb1GC9WHGA2xIqY6sWQMXZU8hTwPqvdGQE799gzg5xzBv3
	aEb1yr7ToBipZOX0omoWHbV1D7gfXTa3o50izFDBl3HpiwvNKzM2Z4PfzgvpM4JnoHQtRw
	OYsohSQ3CVooQipUj11+OHhcAwN8KjY=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WmrZ81zP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.139 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f14dd53363so2016795ad.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 23:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796367823; x=1796972623; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=50KvONIMHBvyKrgUmpfVOVUPS2S+2VSgvO9Jm9X1+q4=;
        b=WmrZ81zPFbA6M4c1QPcNOCHCsjOBRJvFXsqIiUjrIrFVekcbRRpzbcMvOm6dILM2es
         wHlLoB1QxP+F39biZUg2cTomoJWBYIrvwEnL2w6Ztr152YcmeQweuiW6qkvCW2kU5jdb
         evtv68rLLrsNd4jGHf0fnbCWAbtI7e1xKky3Jn6VP5JykZBAIdZKJFp/ZV7KXCSEvh5f
         zhvnKGyEbOtLBY+SgQvV4QZefFsPBqEo1kypsrXT2xP0kSDdPCw2VjPFVm/4t6W/jzfN
         XoSex7zDfC0AH5aitGT2Vt6/HaMo+bR0xw9t24bkoi5tlw5y8jz6+A/OvkGUyXhFNXR6
         /y1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367823; x=1796972623;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=50KvONIMHBvyKrgUmpfVOVUPS2S+2VSgvO9Jm9X1+q4=;
        b=y16d1iNTvm3kzEQYBL1WOhm/SDRgonG/P2zoLcq4enZV5/y50MmA693ZElHDOqAmac
         qAFolrWrwZeRvs4ZRrJQQbYuuKEytjRJxhNHSd2buRgQkGuD7kvOCqIk/sCuIF73BtoZ
         ne1iMoBE+ZFaf4r+yHTVhZDvB9UBqlGm1dDb68Em6pdW3JrDsz11WZssYtOb7zW3y4sM
         sWiqE9Y2tssDq4zBa3uP/sHz49nC8I8PmtmA/y2ZxqICzOho5qPI/WJMp1CWQRdJnjcK
         XB63zqwFCssgGqxAIaeGZs4qISdjUpUtdt5Aqxe+6/olQNZUlAxGbwM8Hv5lmhYglygO
         Hv5g==
X-Forwarded-Encrypted: i=1; AL+hErGnZjoCAV2l4CnGxpUxEjh2qSzlWEByQzb0AsMqyx17D7upZdVeY8F33dHXirNzXPYYkDMuz5Ok1Q==@kvack.org
X-Gm-Message-State: APuU4Z+CRNNjWBkxb/lYRRbSpVUrIRsnL5MI6sP7/5mJ5xkmwSG1DMMk
	0TD2at+ij1tssB+L1P71RP3HEtRaDEmiBnKW6nRYwB9VtaFEhJyxoSC3QF67RGizb6U=
X-Gm-Gg: AZFdTZcRR0qzCQyNzH2aQ9Cvslfhr/LJwOzQGLlvqPyMPlOachN6sEcrG9kHrSo4KFO
	z65Wlic+pXh5eYF46CeoSuEhyJlacd693J61Auf3Gz73vdkmwtVpw/POozB+fKjNu/y70jJCsnR
	Y5Y1WtQk10o36AY+3sCgA9OQLT4ZA61SvFGCx/HhgSzpwiSpLXN0MiyCJIjuqiOy0EMg/UYe4Wi
	yrYG1CpPv1SDutME4QPMDAGCEgXOoef52nD1ZsmjF65Llh7yy82ZXjIRK3VABnFxi7tH+MAn3MV
	kB0cJeNy2OaJNxD75nKYcqBs8J/eQXQCpw8ppgCQxmeadbmeprSt9tvL9bWvc1KZeMLKaUDInYD
	QE5KTEVRfNBFweakuh6Slc7GMWZnS0BPdru1Dy885QSontMi8eloSlD/bBSSgdDefF+fTDaVbSw
	EGrVdZizhA9ySqxzFUCOpmgtJF/R83Ua19J49WdM+4H+tpwI7KEZN44csaJe5DUTqAsw6lw/Eho
	1qyldOUEwggxBq8neCdXZcpLHvfrlti+leItJQLsQX8sf1SG3kdnGuZuS1AGOt6+UM7mLwQHLdD
	PFisCaidwwIEgWnCDUAHSsKSx/DjVUhVjYgS5UBeEUlIQRbaKKMSVavbaVw5rp3rw/qKtcxKn76
	ry2xO8lMOYhvIj2LP7yX3WgyZPlF/17W9rHeP2O5wWLGq+UWDdEBc7YB5794gJA==
X-Received: by 2002:a17:902:ec8b:b0:2ed:2e3a:1fa4 with SMTP id d9443c01a7336-2f1ba2569b3mr10792615ad.62.1796367822738;
        Thu, 03 Dec 2026 23:03:42 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963436sm6175925ad.64.2026.12.03.23.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:03:42 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 04 Dec 2026 04:47:59 +1100
Subject: [PATCH] mm/damon/core: preserve deadlines when tuned intervals are
 unchanged
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-damon-preserve-tuning-deadlines-v1-1-fc3aca86a76f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02NQQ6CMBBFr0Jm7cTSGGu8inFR2imMwcG0hZAQ7
 m6LG5dv8ub9DRJFpgT3ZoNICyeepEB7asANVnpC9oVBK31ttbqgt+9J8BOpPC6EeRaWHj1ZP7J
 QQqPI34J2xlCAUilm4PVYeDx/nObuRS7XbDU6mwi7aMUN9XQMnFly6dvxr1w92PcvFlSwkLMAA
 AA=
X-Change-ID: 20261204-damon-preserve-tuning-deadlines-70ed8f2c77ef
To: SJ Park <sj@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 damon@lists.linux.dev, linux-mm@kvack.org
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: russ49db8gfd1qbot97d97qawxbgxqxe
X-Rspamd-Queue-Id: 0437080009
X-HE-Tag: 1796367823-643381
X-HE-Meta: U2FsdGVkX1//+Jep46mSg497c5sbfE1UKfcJ1WML51pq32y8xl+Li+aha1kHe5i3AIRoh+86rIU0QhmfZAujuZy+GR+JI3mZopLFlHsJ9PGgOI0TJBNsB8xjlqS5KZY7u1vpH+YRw11eabgloGB60l+ZiBr9V6bsvs5ZyqewW3ULHZ/qTDzD9H7HkJzATwjteOo/jliyiQMiYYAwM3lnepYnusukid+hRWPO/TsQun0Jq+dpBRtzg8yReWgSbtM248Dhn9QkykkNCZcHF6+pCDizIGxU/QXGsYYrVutkinCN22Jam8l/UzjsbBmFuUUH0ZYxmjLoBuQa6H7ApBrRbQsmsNWjN7KzV5zC7MMRFhVyYtL3pAww4X7hcHL+Fg7fWwO5IdqjhSc60FfU7qtX/z+o44nWxX4xc2O5GobDcMpQZJNuxUJRBVnMaMt39UJxGCuNmdmOA69p83JavSh5ILHa4gzz95K15WQNcmXzBKAW8pq/wV8wWQxhl/2CRDJ0vyCHDZCuZB4tDlE1qxaDqtDt6O0tPGGXjRa0dGxZAwpLLNoiBZM8OTq/Mc0qOz5g3qmaQrYUiklEaUfOJMrWdNd93B3rKu1cWkeFOUtA6RtGM/xOc2aJiyL2p6Cs6nVGQ6gCFnTn8I12p1M3N8IWIar0rg6kL+Hx6KlIFo3d+JV9SCAc8w7Yo3Ganbj/YNEr+JUiBGyudVzPCQKXAof6O7PSdIs1yBxNjitpJGI47gZJuiuiDDVvxfOHtlp/YhuPUVTJLv3Y5fqZE58i8TVMlRDVNNo48NG1UBXWSaGzgqUGNFL6glHQQGFRg0o4mcOTI6wbHkA7g7O8Cy14dxlJD2ZIMrK4GCGRXMZrp+12E7xmXfWbN6mHupaYP4zcxjNvmjyYQJw2+X88r0oO1gF4UmOw0/KAPSxahcPj0GWT038hwafoQY8yIxAOevksaP42EK9a4ik37EaYwCeTT5j
 rmq1KrDh
 yNqMJoYlVe4kj2ZublUc1u4maRWx5zho5T6g63cLzL4ArBClkW+YoQ7yNcOt020nsq0al6DqTADP9cSLYAtUd9Nfv2i7p27RHoybvj90lcFeTKfj79/SgYssPgVkKINlScvqKUr5CBnEn91mkv7diSHMGMkjRYCqLvt5OW+g6sYavmtdd0vRn1/xFMKdmUDOmLtZzrSKy22ZYhrORFC18yvz7/ltAV8YlCOKkdG0ZRLtq8v6grmGiws0J4epoDcjsFXOflofM9CjIquWHhQa9weI68Z2xhe9G0Y85ur2x7h1kGEBe4h7dXMgc5eShHO6AZetu78VkEsu6LHd9sZysQx1t0oOj12VHUmi+gd9OVR21Q0wTQka2takCLfFrBFn3njzJZZsEfIfHN52pQ0mL5jsclo0zcwZY5X4lXaskoHXj3g6bbOVlzI9TfTVdrn5X6W5SncmoLGolwvV509RkyxdiBpCO3lbi3+Ky+7sjjPlVlyHsAZ0C3YWGFOPoBQr7lToM589/7JbL1att7alWZLK1gMklb4uJkbNfkePHSEkVItwjQ60bmuD7anXBUtpOGii8p81nXogMPgpsyvJK9ke9yC4YFHVJ8yJdHqYQR3g8dxb2BbuWLk1F/JLhyy+1qX8W1Rdcg50mUIaXBnnMHp/RLi4FhSnlgxJCUBMX1nd6eeVlOaPiYT2pAA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kdamond_tune_intervals() calls damon_set_attrs() even when clamping or
rounding leaves the sampling and aggregation intervals unchanged. This
restarts the ops update and DAMOS apply deadlines. Repeated same-value
tuning can keep deferring longer update and apply intervals.

Return early when both intervals are unchanged.

Fixes: f04b0fedbe71 ("mm/damon/core: implement intervals auto-tuning")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
 mm/damon/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 946b28440dff..b3283292c289 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2429,6 +2429,9 @@ static noinline_for_stack void kdamond_tune_intervals(struct damon_ctx *c)
 	new_attrs.aggr_interval = new_attrs.sample_interval *
 		c->attrs.aggr_samples;
 	trace_damon_monitor_intervals_tune(new_attrs.sample_interval);
+	if (new_attrs.sample_interval == c->attrs.sample_interval &&
+			new_attrs.aggr_interval == c->attrs.aggr_interval)
+		return;
 	damon_set_attrs(c, &new_attrs);
 }
 

---
base-commit: 067c5c24cef23d913b67eaaf71ae67e7169a6620
change-id: 20261204-damon-preserve-tuning-deadlines-70ed8f2c77ef


