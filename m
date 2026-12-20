Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93708606A332
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 19:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBDfVSfn
Received: by kanga.kvack.org (Postfix)
	id 809AA6B05B3; Sun, 20 Dec 2026 14:00:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C0016B05B4; Sun, 20 Dec 2026 14:00:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A9596B05B5; Sun, 20 Dec 2026 14:00:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 484B36B05B3
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:00:10 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CFD661211D7
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:00:04 +0000 (UTC)
X-FDA: 85565276328.18.5345EEA
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	by imf06.hostedemail.com (Postfix) with ESMTP id E96F618000E
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:00:02 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TBDfVSfn;
	spf=pass (imf06.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797793203;
	b=lDu4ilrLiOgkCItinp05OTQHEcyocOXbcs5/nGY63ekcJcemh0SC3PzyYbByq9GvizU884
	BnjfR8h0beO/slijsYmIOiJgR0B1TJvimbgR1MrYXzqEtSUPtt6c8XrZDTzSnx/ZOHuYof
	6DLrl6Xsj+2qlm6xlenth2LxyCao1Og=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797793203;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E2QkNi6b9JHLl+7WIZeDODMzA86r/hC6lj0hJAsO/mM=;
	b=1drJSiaL8ow6QpqQUh03Twx1D1kBuWp7hGXRKDmMInb6aQJ/MV0vhVQop9j0hQkly6CXYh
	zFeS8/FGIu8XWcUjDq2DgtY+pOQDI3p3ltAtGIWX2RV4Lg4Txb+Cp1W3zc0at9FA6hcKVf
	7qPd0+m5TCslgyqVdR+3iE9SVVl1360=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TBDfVSfn;
	spf=pass (imf06.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b35e6f613dso9882557b3.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797793202; x=1798398002; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E2QkNi6b9JHLl+7WIZeDODMzA86r/hC6lj0hJAsO/mM=;
        b=TBDfVSfnpWcmkO8fAJFAAZRm/rulSsNYTdsE2tnExnkreUKkZvyjCGQ7nZHZigkexa
         L33qf4/JYp9hvZj0Ovag7XM8KYHtujXSExmpLoXdV0QDTwdeoXKH2Ovm+qziVGQTbGqf
         3r7Oy9/wSB+0TIMMG/xKdU8yPljyYo3T3FPB3vdi+IuTFR+FQUGQtWbxVbclUdHqL9xg
         EDqlduVt5lm2EFlB+t+2gryRSTSFgzycDzqS3SDW8yCSxxx70P2Vcz4veyoxo1yrWKTC
         kIq6tO6zWdrLUGhr7btCMGZtNUf3zzag0qh38FyYhhI5IaNcF0wC3MBkCl4aNqFdsRlv
         atHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797793202; x=1798398002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E2QkNi6b9JHLl+7WIZeDODMzA86r/hC6lj0hJAsO/mM=;
        b=tmRJEJKo8TStjLA6E8rW40qtVQ1IpXyc7qw/3tD2umr6qos+BZ9W0hK0gf8lT5bAg2
         JZZexebz7ArPVRSytuGQjb3ziWPgX7ZRuekY+xSXis/8m1E3F1zt5hGXVSEhiyHd2pTX
         IvLAnhfbt68Kye721UY0N3JCv6YkKP/n2fXut6pIvd76vipXS+sggEvJtR5tKwmLFgfx
         qG6zdxhRPupOe573W2qy8FXGLGsE4ZU7HeCaySOtiWhJOmZW2IFDfjKKJeSD3uT8cS/w
         PhZxccHn4sS+5CZtrFXGndjr62Tfn8BMmdEjy88JRzoPlRk48ahBhc4qQ+ed8Rdn9KH6
         ddGw==
X-Forwarded-Encrypted: i=1; AL+hErEVUcFLvIZ0Z8EE/wdEKxWt4kprpHL879hqTlZ+NIdd3giE70PLP7ZPdSXH33DHuz8ZYPaL/cGtcg==@kvack.org
X-Gm-Message-State: AB4q+uGX8M51em0nVegHsyNuFL7br/+UdJJkngzGVEn4db6fjgmlefic
	Ydst2w967rTvQJHScQVtYDXf95i5S0r6KJgXWrM2P6DUWQRAjSByJsI=
X-Gm-Gg: AZFdTZer2et9h/KNWbS2jHKUX5cPblI+C8yPiGumiBFokmjUU9nSOPMtrApvfoGoxER
	wlY89X/WYpKE7JQJBh4c0IwDyD0m/ZbX0JJUJprniCL6bm3J3OPhOaZ5KKVY4YB1fTbMzIxIl7B
	/OF5GKXIl+vREYNrIsFlVpiDa0gzeMnNSuvAhDr0phqrpB2O/JilXiguaxoeUEBqIfuVylL1FE/
	m7IQ5BuZ1KXeBQViHvroSKVnnMMCSO/RnUg5dUzCZ90q2jBT+XcoxZ8yv8msQqzO7BygliTvaJr
	EqlzW9SjzL08siwquo/9vitqe42sUhEJzhyXzRTyiL0di1/Pcj3LvQMcTsUycg5ARaH8WVCRZfk
	zNn1yqT1rzInwyMH8hoC68LdBh23q84NyuF/ZdbszyQEhIIxO+Q8QF8nTtvAU1CbdQA0d8MI0tW
	OWQc8SLx9GB0o5mIhSMh0pysAPuixat97gfnpXG5KR/MicRnC20abicokBjCPTk0BDrLUROZOYT
	H/zCGCl5G4RnY0Xm2AosQ5J4jJdUu54PFQ+Qop9zGVqPGCZLMKK4JDuziov50U5TkTDkxvL7dWg
	1EG3tbodRmhvjgLhd1lkpS2dwfRB/Y4+RQ1jde82GFeVAfVBYHM0bAUQmRXUn6old7DNfuHKv34
	CGs2nz7/QBsRb9kq7SWI=
X-Received: by 2002:a05:690c:dc4:b0:8b8:1305:68 with SMTP id 00721157ae682-8b8e33faea6mr20887737b3.58.1797793201967;
        Sun, 20 Dec 2026 11:00:01 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2efc9acsm23410517b3.38.2026.12.20.10.59.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:00:01 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	dave@stgolabs.net,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org
Subject: Re: [RFC PATCH v5 0/6] mm/damon: PMU-agnostic hardware-sampled producer
Date: Sun, 20 Dec 2026 10:59:58 -0800
Message-ID: <20261220185958.63423-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218054825.184609-1-sj@kernel.org>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com> <20261218054825.184609-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E96F618000E
X-Rspam-User:
X-Stat-Signature: odrrpq4s3kdk9x7ap4p5nixmsum3b8q6
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797793202-505786
X-HE-Meta: U2FsdGVkX1/4Qh4LRFKXFe2lokPBptLqK9ZavtiWh/8A32o7e+9C2M7WdS82iJ64kmUkejOLDh7rShchhCn6vfeTnjJ1125EQ7WcUtgu4BpQ4mAWwNO1o9dnIwHTrCERBABdQIJgWFRWM0CIWWZNWIb+ij5CrBcAKACRCvn/GRRSPBoVG+ip+iAbglENpX43vUk/T0wNeEcJXvSg60nlR3O+AEFUMfgkvlQqSO2eHEGqOoI6AyMI1d9/m0Adm4LTccZhbbsu2xqAJCE0qY2ENuon9T3OPeUepALJzPQ5StefN8fRoPT9vvJtWZ6fDOOmkS/cwSIZpmB++NYKNqWo9mqCMn3iRBN9TzZjEZt4Z8C75cNN/m8PTEisuClFMpwU5z6iaSzHGJm09U9g6meAVXHygEAdimWjBImFBmd9etKLRiMA97YRyJtq1Un+ijp3EFRXjZMQV9iNZo/28Ozvn8cvsddbxdBQEELP5Clt+D7ZVJPivSJNW3+pBvUn2WDjtG1vZJzaOA0m9aNK4QcU/PQfrIzrf545WsEToY4r8cMcBFIoAyHK7oRm5qfILJf0d/E+UYXNLG43d58lJtyBx9iRXsQ1kSiEZdMcOwy538ItvT4UCPBRl30kp3I3sVB4lBgPHv0lsB0oNmlWbEpnSvt886JEAwAFySYlg8kGH71ZO8R3UZ9cxNjNxXJPmGFwr+9ejIvfvWybHaiJGyCTYmsXGcPqjVa294TKCfrFBfmk4Ng57jAduJSYIe5mlyhSMpOID/oyKw7rtcnz3gTMs2M8i/dj1FPG0pT2Bvz3DirXBdHodGev4+0UON+7ei8nQKYUw36/AqLxOQBbeCmK/vdfsI4aqUJV7lYeAOCejKk1knfO02JSIhY/wNuqj0bZ1Kagvq7bmWjAoz5sMs5nT83KlqHnxFjxOa2yUBWIvUCHKT2gxw/bh33gDHNHAe9k0w277i5MZuYnb+5Ekx6
 tU+rXe3R
 FzsZbns5wZ8v/MD9np/HBFKuxEzYniwI4d5LpzRPKlCN8ZrqdgFx8kfa+iWwp4oHAKB0WK5NnLo7KtQnzq7iCfnr+DlkdYgFY7PEtgtIdqBCVLB321MwQxA1uEk2fD44+f1PQEgJgrlwtVVJaAWDw2Vv9t7BKZc323rU3o8gn7Ym60GYuvmpqzejbAecC1LWUV8tNSiK1GwMVSnxsO20pfJ/36P2KNWW0IWAocznZBRKEqlYtwX1QizHMYAahLMcqLEvd6mM+gGC+sIJdlMdU/f4hj5CWLuaLU1z1yl8DixqQewIVHtc8p/YV8VHEKEKHkuN/KeTycf8+wraHMfhm+P+lpwtFz77cFi5U2dyLyf9bhiJRBb6tSjch+UkXtANkUwVfNkpM457pgNzxtFtF5bna2XoLFTwzHPjI5vxfUFa+/pc5nter77p3bvcN5tTR0pR6mtOpd0QJf7/wYV7MhlGFNM6U/LDIdZeCeu8JkiQJXaiIT5/w2mfYiVI4/E1lpF5B3x57xhAfXhlEeZ//V1aGRLF9FWqim9kAiUaofzoMjQlkQdqE517sMVzGSS3o/tMQxBJ7ViS3ATMZgu8o8IHgos7IaxA1OpVH8bD3ZhlVsHmSEdgDRkWRibZfdV+OAKa20qhJV4hvENxVUlKnbRTDL7zt5Jlz/BBb6hMHatkBMvjhMrUYoQAX5nTRAhuyBbZ17hmtmHHlXyFMyL7BBzXDaQcv9qCCo1yn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks. I understand milestone 2 gates RFC to PATCH and the
interface should remain a prototype until then. I will address
the other points in the next version, which I will share soon.

Best,
Ravi

