Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48D9D606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 19:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8P41Qx1
Received: by kanga.kvack.org (Postfix)
	id 376206B05B2; Sun, 20 Dec 2026 13:59:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 327266B05B3; Sun, 20 Dec 2026 13:59:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 215CE6B05B4; Sun, 20 Dec 2026 13:59:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B4FC86B05B2
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:59:58 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3394041213
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 18:59:58 +0000 (UTC)
X-FDA: 85565276076.18.5B418FC
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	by imf26.hostedemail.com (Postfix) with ESMTP id 653C8140016
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 18:59:56 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=V8P41Qx1;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797793196;
	b=TJ5+3UQNG9omhWBbIE2LhanhofzSQCQl246ofcw3shWWkPx1bhhgk0sSjx+zKPIBJ6/Dnm
	0O9f85yTYHrGB9FfkWloA97rA/2nRyl4HsFr8mYfWZv+p90EFmNgRxYv88wn6wui2Kw1tq
	SZ3Z4oEZl2a/g1zYebGeYFa0PzEk50Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797793196;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Al23sk2DbNEE/P7tWSvlE73+9iCs+OCRUzaNHHKlyps=;
	b=7vlp6CfPSwuzPugLuFqYA5ggvsv8SSlUSr6S2B0hFkKzCO4BmDtaKRkirKTLLcUpWovN/W
	28rso79jo/NMjm3ocqYvzfQ1Wa+iSGD8SjMJoLbAfjsewXRAZHc6+9qAs+kK6UUfI4DPUg
	P/7swaVwbPyqwmCkirONSMbdUzDbm7M=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=V8P41Qx1;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-679a0b1c35eso1534903d50.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797793195; x=1798397995; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Al23sk2DbNEE/P7tWSvlE73+9iCs+OCRUzaNHHKlyps=;
        b=V8P41Qx1p8ZFGjdzP+EsqF8zzGZKy6qLYVYN3KuNGPUljEk9jIp1i5q7ScbaX+rR61
         ngUfCj7d1t5wNOmfaIbkh7oBrIohE+pGerVuGoFy/R47vvlDMHDzrqpkdYXvVNlNzJjT
         ydVkyIypOG5KQc+emFR+PgdlcpqLXVpv1Som7YVmA2QtaFYDTdH1c14n9ScgK+hMK6r5
         qO91msEm5iJ2RJZrD/jWIvyg54efCGQESjJnE5W4yjb1C67DUTWz3+8Rd3l3xpUXHPdV
         m4fJg1aTDjgztA1FgoTvK1R/eSiKP6MTLsn1lFaGw3oYPqrkMoQkjli0pruxYKR4zM1r
         mOEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797793195; x=1798397995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Al23sk2DbNEE/P7tWSvlE73+9iCs+OCRUzaNHHKlyps=;
        b=NmC+wfSpSVK4W5W4DlaSDTIq4sszSVY8NVDUv7P18CE+II+SPWd/8cNqhjIFuPxpr/
         WTRKgMog+zpGPHNbn1LgSAzL0/aXdFB0VJY1tgiVK2xmhqLjzjgcT+SiPJ4GIKKU97Va
         7KnOupR6FlkyHW8L3GA+9QD022p/3VqpgRJR0VotfQ2HhuqIqxFnAk5ZOudeybGnm1vX
         EASCz63yCJ6gBI6Cu6SJk+p6SycyuYHc6+e0M1z7ipx9fDtEAqQpHmZqF14HzYEmZ1iY
         RsZyAI17DG06ITAZAMLYgA/tgtjlqEo1z5QBya2fnbuXYMtFpX9caE7vNyJsUsdEdd+3
         TyKA==
X-Forwarded-Encrypted: i=1; AL+hErGvw0eTaDIgE16HZTnn9smISOTx7H/uurbghZCWR5QIUAq/YWLDsA9p8LEFSXY7J2KC6eM92X1lUg==@kvack.org
X-Gm-Message-State: AB4q+uFpeN/ZGk1n3E4MyBjCw/BispdqJg1YuFe8PPUnZNMB9li/3CYQ
	jEQarFXZt+uCGWlL6vZ8rIz17DnJqSB+nzvUppx7v519vAU/Y9aUUjY=
X-Gm-Gg: AZFdTZdCOW1PZPcDb63D6tIlpZlu4wH2W/jV9FQSf+YeaU0VaOP0rMRIBzyLopqFPrQ
	NlyAdCbW20p7X1Bjls7WsP34GPAPMymqzjOjBauIbycMCAPEf7Bqhg+OnkpfSIhdR8oEK8WZxxG
	hVDNG+KsnaYxrkdLofqTDzC7rZvFZO/Tqz7hn+ihCY5ifZyY1jPF9K7z+I2V3ODrtp7U6RVCCQH
	LnQLgvp0DomOgXgjSZqgdT8uc+GtHlZzTLi22zCWm3uAPPQxcaA0diy77tRPlv/YHHMYMEy1dsX
	qgGLToxUVGyKv0YtiMPBl4ldUwz8wpk6WKmgBw4aDS9+6v/TAv0dYCjOacZde77zWDPQVDgUj5G
	lwTJpRaaItKBM7JU6kQ8DW2ZtK2TdktQSDHeOGN7fGf3PuosMGm59oU//n5ckLCoH8X9Znb9hun
	fZ5Ed1dEdkUYsVcIGf+xI0Ucs7WtiqtqNAraho3iMpzHMZZdDViJ+oW/R4kJ4ir/3aIN8310/3x
	Yz8sb0eHmSD4IX+j8HWLjJOVypuziMQAMbLNAQdMTDJLs7CYnz657n5kAC0rMAYNoXve0EEp6Q1
	KQbpdf0leets5x+aD6stK8u8sNmOa7+GwQgrdav2vTSegVjoYwFdDF+PbF+GXBIAqHp4oiAWVQi
	egZSTQViYaRlQTnXx9w==
X-Received: by 2002:a05:690c:686:b0:8b0:a37a:b1d with SMTP id 00721157ae682-8b8e338502cmr14736937b3.24.1797793195418;
        Sun, 20 Dec 2026 10:59:55 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ebf518e4sm17911887b3.9.2026.12.20.10.59.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 10:59:54 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	kunwu.chan@gmail.com,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/damon/core: add damos_quota_goal tracepoint
Date: Sun, 20 Dec 2026 10:59:52 -0800
Message-ID: <20261220185952.63398-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218052624.184380-1-sj@kernel.org>
References: <20261217205838.42752-1-ravis.opensrc@gmail.com> <20261218052624.184380-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 653C8140016
X-Stat-Signature: 6eikce3zum7tmgsj9uhezr8d9ukfpsti
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797793196-649293
X-HE-Meta: U2FsdGVkX1+e54SepKdKb5qtupzgxdBz/SJJWRZ9bzvIIah6NKYNpQklKJyEnAjRCG5VSyE8HpAlGU71D6kydhEsck5HdnAk1vjNeTa5Zt9EEDpZRIqQzaPmahmzCi8Afs6Pjq2FXo9Mo8qK1av4Y8X/jq4Br3iBTS9iRl/LY+BW+XV/eMCCNQxg9zMntKUVYDwafv2/Fyrp7B70JFpE0BPY1gUP+zj1nTi2f4B/iLAWTSlt7bw3+FphOpABnCvAtw+41DpmcifDtUxQK/9VhvDs0BtXBKI3yk0T8I5bwS0X7ZpMnjEc/ItytnX2O1aZuBqllcqVcY0Nt2ViF/NSq8L848FKGL7VmLdjA2L+mYb0D0QkeHqVn7GXazgNzQjmWvHuDHM+B/msi0TAh+jRPg8sXlPBeUfTjCP/sokpI6Q/6VBXDD4w2J7ydz5jHh8dp+IqMHw99l4aeJvOpugrucIphCQ8MHFmNNXkj/ms/yz3Nd6w5sygEnHiUf/UkFljYtMaXlFGx8zPtH8i4Dv4a2xny9BIww7Dum60M453fWMg3Xk2B2O2R6UPj550IxubphiVAGAozBzpHiclCNuyVL1PaPOyJadk0vRc4BIlsedTJ3QztWb65vj9Nanf3RVKcl1nGHgP0dSrlO3BtErYhBoJLDg0S5dU55M1Ts/746jPljjFNibeeAoAJ/KCbuijiGVpmu095p8KHRBlKu7erBj2L8EEXqN6Vi8a9cnpbqhMHFA1JsRXuEWFbqBMspOlCsw+YW7kzLuqf5amkXDscQRhYn3/WQUDMsRFbPNOerlMPqAXluaJuGGu2N6RXd+5JkEkwDkV5MrdcnR3MDAI4320NXi8zVwtQows406hqF+8hVldOcd0WemA4AVdrIOyy2vw4XuqXTfdpUxwuL6KctcBgFbs2PPRrTS+wpTzcfAmUEkNGx1V1rRBV/QkL2dqYwX9dVLTaVMW/FxJokQ
 t+WAv7r6
 6R3FiZ6OqCLvWsJFHK1qTwHchVWKuMVbyoE0eq6i1oy/+ufGkJ7ogDy3/4xgX8huLF7dzkg82f4DvJXJd4S0oyJeRMju2Sr2fyyRAsdQnRln/DOIpt0cgzwJuAILajCp/IV76A2DX1PYYdGwphNnq4N7I9o2xD9qa4cPD81FcCZZCrbaq911jogGdJf6NcP9qFGT7m0jig+2U1zY/iY0uCEJwth2lTfbWSIfuxcFkQu6u2cJ+V6kWRtCZ+r21bvAhQ1/nEOwjGla7A6nRg6/uMtVumyT0+wOgc5sYKdov8mYNJrEyX2wUO9Te9a7JBFPfyDiUZrOM2xWJs5aqx/v0NvIOzNQ/pCH1ww66PMqQ3ffRsq28zlzWJcOFL7DQYUj78p0rBGJJNtSizqzbnt7JSwsBYjU7RNz6SfS0mE+uOzmXQSdwMLhCRvdazVTivVqv1lrWdBjkjrJIrUrWEC23QHw60XGajGI0IAX7YqFieU7OnT/cHYokST5i8nO8QnoSMUmW/0bkYDa+G8GzCcDXk1gz+raclW7X4iPFoYcN0HmeBsXyN6JQSs6kGdj+MPoULuqMxL+VAP5TQqsFKwV5RVsH6EMaLbTvMKqmqlnNaE7t7/NIMdwNxBBuxe0+PO3j4p3MksH6uTFZi2zWjnLctQC21l4TUnDrP9TCYhpxxfLywHPFZ2Rlgrt6Ztt/Xt/2RuJ2Xk3K/ThZx5qlU+mbMjSs56mB8OT1t4rDV6ofMTh40mUk4BK/XC1U4qtOmWcLm1XNFuND6gg1qLo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks. I will make these changes in the next version, which I
will share soon.

Best,
Ravi

