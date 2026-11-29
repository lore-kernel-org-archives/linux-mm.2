Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F23B606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 23:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rcyBV4ct
Received: by kanga.kvack.org (Postfix)
	id 934796B05B2; Sun, 29 Nov 2026 18:53:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E4EF6B05B4; Sun, 29 Nov 2026 18:53:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7FAF66B05B5; Sun, 29 Nov 2026 18:53:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 589736B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:53:02 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C7036160521
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 23:53:01 +0000 (UTC)
X-FDA: 85489809762.09.3ABB230
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	by imf15.hostedemail.com (Postfix) with ESMTP id 02349A0005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 23:52:58 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rcyBV4ct;
	spf=pass (imf15.hostedemail.com: domain of heyheyco@gmail.com designates 74.125.82.44 as permitted sender) smtp.mailfrom=heyheyco@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795996379;
	b=QL6LzI+4E15qFhOypzfIUDbNRpsRvEIN2rhl0+wMjSt33HrkoNZ6/Vm0IGx2uUk9Th39fL
	tOfso3UVYjjz7Kmwjc9y2IXSH/Bzjd5rakPLsAF0XXPcGUkeXBgBmH7FVg0F/oj7Xhb2dW
	QrUN2TjaG0349D4Kv9vhw++MqlO/kVo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795996379;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HKWlEFe1qSqF4zp9cN8cbbxyL9PzRfl+ebrHuhqREjs=;
	b=E/zq+OQzS1CHc7TAvAqnvLXY8emRXCkdVRlIkOGBSsPYqRbXMqNXMq8qO9AvLGNkvowtWp
	JGLCEAuhR28x1Z5r3mEfAsWnueW7/SwGRiyyvscZXzvsw5q3vzlNDnDsoGflk+E3fgpbjD
	qbYKu+2QGCer+UIcyqRSW7kCwO8R65E=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rcyBV4ct;
	spf=pass (imf15.hostedemail.com: domain of heyheyco@gmail.com designates 74.125.82.44 as permitted sender) smtp.mailfrom=heyheyco@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so14738004c88.0
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795996378; x=1796601178; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HKWlEFe1qSqF4zp9cN8cbbxyL9PzRfl+ebrHuhqREjs=;
        b=rcyBV4ctCWb0JgqZ0oA0iQs6l0IedEoNAPTUE/piHkj1/UE1ZdcLheqjYKwP/E0Dqj
         N7sV1aPkt21qpXKeF+e+RsvveBqlI8awlj32gcxGi6Ms4ZZmjUcOg+Lwnf0ywz46y2sA
         5mxsLyMwUYX1cSoqp1yAZ3J7iu3mOQu1gY4J+VIa4N8iZQ0DQP9pLYSFaNEbcJXxN/PH
         TbhBDCmAjDPYTV0DMq+S1/Ve0N2zzH+JhJTVf2JUUerJMGPljQtm5nBwH78k97kLbAhu
         9utxf8V4KjQq3wopaMnWLlDcLc5fRfXFi2JWwGt7UX7IhdPPe7o+6iBKLOJ0kXhpEAuQ
         mIHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996378; x=1796601178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HKWlEFe1qSqF4zp9cN8cbbxyL9PzRfl+ebrHuhqREjs=;
        b=w46s8IfdSntot7e3CMQQouPq0Eu5aJsLBRA6e6/hPrlOEccpc0wkWUnu22BdHrD+nW
         9nNprWwkrr9p/rNdweRg+UXkVE5f366AW0xp1JJ6WDfTCLzZ5dVUIHXzFJRBjDhVeRYA
         JPnwH6Jae/TNwpWP7r6H2csb13iG8WGVB52DIc2j+hozC4Iw5e9VO4AK/Ce4rnxQSCaO
         fSLqLzdV48St0f+WnuHxkDk+7p3bfiqAvJXUlQsdu1uwUasU6jQVbd98JP36lYeWInjr
         FVt3wTJY1UWZ7kSYTL+kPDzwrFfb8TKlEmV4o1U4482nUXUmh9OC3VynErsAVfUr79Jn
         g25w==
X-Forwarded-Encrypted: i=1; AL+hErEYQfAZg5IY75bbyk82byODj3UNl/EkxLcpQIpfLCQltA7K3VvTzCOLN3i75+a3qo3xGjYkuQ7gCw==@kvack.org
X-Gm-Message-State: APuU4Z/MGwSurufTo9SqsZ3DtlfFdyR8KySoCFLQ0fz17IkD6d9RWzaM
	iZBXnD4zvXj84RSVmgWGOQNpaowK0m8jOOrh6qq/mGHLOejv+JLHxNpa
X-Gm-Gg: AZFdTZcAFB/+xKr1ftXu2KumDos4OS2uqoDe/y4TJkU5XXrpkh7q00oLax3/ZI9ssqp
	fdyoxBqck3Q6oeZDaW2ymMEu2r9BkstybGqjlQV9tivT3+0ug6w2L6Ihji6O3RBz4WmO2c0wXp4
	KcsL5f56RzCRN8OWVBRGrJRQgHnsnO6gzYvCTGkWkcFULTzvMKxz48X4bZgeFLVnxu4qX5HxM25
	r5rrQsaWV3cz0H4+gc0ACgwt5GtgA7ZMrCHfJvIdbEJq8qlW1ojMwzlGTiE2q5HSyddldWLE7FS
	AkaRoltpU9mnQKZDjUKUChuiyGexcADQ8c4ifQNlCgZqJYUJDxyaqri1jOcZU8AVjWl/xvZnwH7
	QFuz+DxH/uIZkKt7bp755AMAdikAI30VgFaUMb01+jPpTDHCoLOyaFIzd/2k6k1eH5syxfePI/w
	uvN0nTG41tQcXUeoa+uH85Hz1iOHjRbO/VZijbjc0pXYwzJ4Oj+KzpfvBBIovVReWX7eIJWCMmA
	cM9GGLVHmsnWOb84864xFJM1PdNkl4iueSDB2diVtGOJ3j2Ku4ZMgTgpfVfUOvbuLG7lzPNc7sl
	lbdYDDA4UldS/EGqZ2KNNhsPkEp698Ng4UAzwROSaKnil5hK5D7HGEG71bp3wpPSBcgVMNhUecQ
	Rq+MS+vooxNk=
X-Received: by 2002:a05:701b:4513:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1b5568cf65bmr29867803c88.32.1795996377613;
        Sun, 29 Nov 2026 15:52:57 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm68432403c88.0.2026.11.29.15.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:52:57 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in xas_find_marked()
Date: Sun, 29 Nov 2026 15:52:55 -0800
Message-ID: <20261129235255.848478-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org>
References: <20261124213424.2224554-1-heyheyco@gmail.com> <20261126190847.3064508-1-heyheyco@gmail.com> <20261127222110.3755894-1-heyheyco@gmail.com> <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 02349A0005
X-Stat-Signature: oowf47fiprjc8ff9hg3id363p3dkzxof
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795996378-408193
X-HE-Meta: U2FsdGVkX18/yjgQZDhkcKWeZQv8BRTundla+ec2h+2r/atpvMex2XZRvvHNemdR+042qtOGv8ojLbDJoOMVw/WLEDwkpk0wesfSnEY6r1VXZ+n+hVI7InMCW2wks7+IZsO/mu6oTtMmLqv0zg4ATWakJuukErBhWn/uwOE5BJyWniPOwpSeWfUdWkgl2qtdyR2KtjH2w4OmI1fCdPhRz/fieCE03ANw+MOAhPQQCwPyeed6MakxQQkNYqyYIaIPcDuGHc9gs1rQovZ9BnRbGQ6G+jiYMWIYw5mld1SGJOWFdg6XXdrZNz7QkIgB9JJtWl9oZbSwxx2dxsRRgOYSNfWkp1xAVNuBi8rWnvcm2Fmo5zFFI+RVWFz8CY8m4gnuIYMVwF8N2J58EE33J+jWZTBh5nwKUzJNETrIWQE8ePVFaEYf8/zqC0XbKUv6cMsgRdskE/M0vVSuq63xXA8pvOFgu2487ayUsSM8uFNz7eJV5Iy13Q+YzymDHd7zZ3ISSZJ0eL/QKy7T0iMdR4WQt9i2URG1O4mmnYelSPtWRdO5GfrDOI3VRXwZOO0cwGqLCAI5vP9LVU9x4e0amLA0JBpjcQ5Aneqeo9UtkXXnlR2by0L7Ize7GJEGiqLK3bHWrBi+KZomSH5LQrRYuN73SC1ApvuFQA6+LTuKPViRT2Ys+R7H1N9dIap0fvxKTomVpk69LqFqnSPmTFQ+m38DIIZR3ROWfDU7522qc30IzFkIhrSylK7HYJigNBqxygF4G09lNZS3j/HLsqWqRVrz/nqLmioeOxEaipufi8PDZ5gInJPQs7l1Oqni1Y63/8T2S69OnQA/OxbqVj6ibB1NTIWwJr9tMd75CeV+vDLXLor70XYVajHId856mXixCSwAQHBN61rEsgv6hE8UmQU/YR0xyoFAmzPUhFasIIGHXleHJm0lneWa+vaqDi4Ts5kt4Wdj0w0F7FDjZ4qKTWR
 90jzQmAe
 1rB59lrHrFryBpMGVhhRWTejhgJdf4d4n7cwWER5j3YawQf1XL/0u3fr4m63fuArUB/DfvGMAlcY/OTkCaMKdZvaUbveH67UYz3TP4LWHocCTaLlATWGIRhtlNazlfVmwXtXM8LecCUT7c7uHdUiU0722azYyucDLyq5YBRMFt+hVVidUouvoSV/p1Tt9YkycO4nETyMHBpwTwlZnvUcJmgSDYYKrWqk40t5U//Gwq7n5n5jgiFvzYe3b45L8PyVIOI5K+5AMZdQ/gS/APDn9tFrCvH8Gtb6nDtN01QbS8MyS0jYnRG1nP8bj3q5UyQ+eO5UeEqUVReHeBCvp25fn/5fJXzcE2vzAMrjdlS7fuI+EdZ3ilozqyWqQ5YNBY3WJpfkoaAyxXPW7VQlbAOKkdBbBgjpEdfpz1JVbcqAL+cFbMZCjSK82/Y73JCvgoKPTl+iGqI1pJB40sq6BjsAJT4dsP70sar+ImaP27PUVF8hbfHz8ox25YLNpCflQGjDxXI5TyqWI2tqEF6YwNCh207WDT52s9fknQ65ybAxHBx9n7qA6PpOAFbIQ4gp2qMRMre35yZoSHQCzRciZv5vhcVCrklv6a6j0HSAFoG21dcRHEajEFhvNTOKB+7TxQiB7TY+46NhO6tngHqS5AZijltd3yw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 19:12:03 -0800 Andrew Morton wrote:
> What is the relationship between this and Krystian's identically-named
> patch?

Thanks for taking a look. Krystian's patch is a4e667346a8d. It only
changes xas_find(). This is the same fix for xas_find_marked(), and it
doesn't touch xas_find().

> The kernel was not built.
>
> Well that isn't encouraging :(

Fair point. I've since built an x86_64 defconfig vmlinux
successfully, without errors.

