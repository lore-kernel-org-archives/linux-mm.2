Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66422606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 08:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8LYT56L
Received: by kanga.kvack.org (Postfix)
	id 29D986B00EF; Tue,  8 Dec 2026 03:02:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 227AB6B05B0; Tue,  8 Dec 2026 03:02:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F0106B05B1; Tue,  8 Dec 2026 03:02:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2A8646B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:02:07 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id F26F440C01
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:02:04 +0000 (UTC)
X-FDA: 85520072568.06.6E053B6
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	by imf31.hostedemail.com (Postfix) with ESMTP id 1C31E20010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:02:02 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=g8LYT56L;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of yusq77@gmail.com designates 209.85.210.179 as permitted sender) smtp.mailfrom=yusq77@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796716923;
	b=ST8XmU4OPDGj5ZnByQnQxLtdFlGZySYzNGbxWZbhITpaLbuNtvDrX5Jf1atVoQds78h3/I
	Kc3P29m++oe3+nDP+yDn0/nslEgdO6t0oq/S2oloBpgdwAsBNweTXz3AUYtVcQUxCKWmn9
	alVtjYTx/T0sy2Ix6RbNGF5JpwXt0VM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796716923;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4Rzhgf4+3scmWp4S38vyAdunA+yGgMasdvSqg1YvYzE=;
	b=ku2Km7/bcznItRoJELS7Zjotr10wHKh4bDRVvzTnw6FO+7y2NFPsYVv3TZgyboo2CHzgh9
	Sv+bGX0LCX0/oAf/7EEJtLoBWFpvYuubyQR5Cm//MTqGZkQEjtfCKZq7Q9RC8XOmjRAK5T
	ZJpkA7io6BRw/QYcetICs4dpIQpqBAY=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=g8LYT56L;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of yusq77@gmail.com designates 209.85.210.179 as permitted sender) smtp.mailfrom=yusq77@gmail.com
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso368947b3a.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 00:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716922; x=1797321722; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4Rzhgf4+3scmWp4S38vyAdunA+yGgMasdvSqg1YvYzE=;
        b=g8LYT56LbsqidSGNa4USIhRVwsS1J6LUYnjoyRDwiDvui9NJVGFcg42jtB+Gw2hYm9
         hOlGyDJFDml21dSf5zw8Ddv2zGMV7zHGdvf7EAWuAAqEXEK3vDjFtZUTiWtsvHc/1MqC
         IQPuXnCRNTfE8fYNChpy8WpMLVXIiXdDe/LBI51E641ecqn47z08M29BysgWw1Y0e3Y8
         MqG9qwt8laiJjTgfYgh2qFEsQ7HWUH2FiIrnIOrhN3kKBur4nVtsWPYuvjxH0EFRI5fB
         9FGI/21Z8iqBb5KRJZSJAR52y0/nOEFOaH/Vo9KIiYUGguuz0sknU2NL5zRNOP4346up
         vKUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716922; x=1797321722;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Rzhgf4+3scmWp4S38vyAdunA+yGgMasdvSqg1YvYzE=;
        b=cF7cwxKxh+xl2ZPwi74mPWBX1OXAglnF6XwpeQacCxoMTV0dJroPSEHRxLsb5bhpez
         E4M1Hvs817xEFLn0R0FjwVyrRBpr1uYlnBaYS8o/fRdWORxkjTun9841W9d3nsq2A83f
         i+bQrrWo5VOczt/OLyRiMLn5a+LYSIQuAQ5NFQ6IDkjTeVtrOXl35A+y3Rd2c+q9cGsa
         Xy/jJIQJz5srb061VnYlwZXuHKCliEAlDrmkv1DHZM8F9c1BAQQdtAMlcCUx/ZkeFwFy
         zn2uS/Y5uTdjOgC07zjcGM+COc0YFdNGYKCpQ3FIR7lxX3RjuW0OQtN4/72vIg4h612D
         c9YQ==
X-Forwarded-Encrypted: i=1; AL+hErF1+E2L6YOSSoXY9gRv5sKOnAzY5jluueR80uVZH109gRw0SUsUPMMa5pBaxGXCbJuUPQ3KcouGOg==@kvack.org
X-Gm-Message-State: AB4q+uEqIHAobLADvXUGOwngTkS2m8LWjxLKERDB/l8BiFhdEj8UH2Cr
	t1GOSGBocEXnDyRAyJXKPgVkludvs0UpmQ9z8aT8/wa6GOEpF8w66Jqg
X-Gm-Gg: AZFdTZfOLBo5nmm/i64q8gognflFKDRtLLQNzqA52y5W3h+jAQcR+fzO2eIu/8J90QP
	vSe2axOxF0goqFYWi0ffpvS6YBeco+bqfbBbXE3sQg46J4xv1v2+TRoWSfw56FahSzN8IoyTfJz
	BRxqvyzfEWeTSugTMTIBDS925+5kYnJU7uiFnGdy54k6z2woNaak/+mkzrhI6foKNlv3Y/D7GG9
	TKVZ8lpTkz8h+iymOjQbSPopoUGmvKTFs/Goyn77t5ljyk8lAViDVyRGgPxGMiThIrOUEeJ8TFg
	CgQAG2utQ8sbkw9wFWq66cV6tNuysjp9TN0LmJpFQnJfpqYYf1tyGe45Sqwf+efPVpm27XoGobA
	1+dHHWNkE/FtwRZPNWz2mHlGz42R0HKHTk85HahW75FaNZQaFw0EXTXeKPoELRp+4iOaq/GlxJz
	jqQbfo3Hhge+uYNwDpJvxfFyOsZunQoZqWm8Nqc8VtHENUH8PgMyC/CLjIENfYag46ifl9Ya5ay
	asY5eSYWMbJfjbqJvp/8wwQ9uwAz84U8KW+lGWdBe85nbfJyiz6OTVbL5k/a3KtHFM31AQCM5Oe
	FI2bzzqhnquTwdvKCqFN73B9Qg1WF7a/4Yj3VnbNJIUpur9JD9CEpw==
X-Received: by 2002:a17:90b:2f08:b0:3b1:6689:a016 with SMTP id 98e67ed59e1d1-3b84bd39b69mr1099541a91.16.1796716921706;
        Tue, 08 Dec 2026 00:02:01 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b796469dsm63966805ad.66.2026.12.08.00.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:02:01 -0800 (PST)
From: Shuoqi Yu <yusq77@gmail.com>
To: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: ocfs2-devel@lists.linux.dev,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Heming Zhao <heming.zhao@suse.com>,
	linux-mm@kvack.org,
	syzbot+00969d07ff718daa64c0@syzkaller.appspotmail.com
Subject: Re: [PATCH] ocfs2: destroy the jbd2 journal outside journal_shutdown_sem
Date: Tue,  8 Dec 2026 16:01:43 +0800
Message-ID: <20261208080143.10791-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <415631f6-e3d0-4ed2-baa5-5a6a96781157@linux.alibaba.com>
References: <20261204045133.110057-1-yusq77@gmail.com> <415631f6-e3d0-4ed2-baa5-5a6a96781157@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: w5bmwt3u6ewwpot3w9dkh3t71c7w96j5
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1C31E20010
X-Rspamd-Server: rspam07
X-HE-Tag: 1796716922-312392
X-HE-Meta: U2FsdGVkX1+4oxSLyonkgcxWw+QcgTASCk/dWieexFfKLwq7pHX34qMYRDOx5teB8iAjWAZYDyyf4ddpA8vkrFCZuS2Zl9H3Fb7+feau1VjyMAWKop/Nrw+ndBB8jOWII1KxmO0ya/kKBfTYh5k00sADr1ACKM5qoCxNwcVg91MpvAYKEuQwvtg9OkFFU62i2UUJvbnkHRvCasy6d/WnHad40p22h+/9SWMNsUByQDKKHU0DNCTumVdZYohoMwgkVSMeWMZd9nOw94182OM1iEzv2pI+bZeR+A/Z/XQCYwz4zEunJjs4aKjbEk20ee50XIYh2ORKrsi8nmJvhOcC8LJO53eRntMT/Nyw65rZaT+vSM+6olX9hbse1PLZizf6sUUoyrgYl9cFKMyC0yGNfDAZ9+BXRoLIA/u7wxrlOrAurpHzCIYGsaIF4aMlHn9Z94yEc3SD97jQYQqX2ww5xjTO2j3mMBm+yoSI/7gfST8yNuFQZUBz3nsj4pYB/8BCNr3Irwn3epLk0pp358+UYb+w6o4hJNBywv5xo+CoWyLaANyYtqTGin4NN+ylOdrkLWaFlDMLgbbVn0HZeGtJb7SG8ReTq1Xk1SiLsx0+JgwiTSawpd5xLPMKFzJv8G+Z+3xOvg67umq1N8hX6v42xUN2gQ6WIcVsLxnp9L1iy3orT+eHPSKSo57N/IMNP5yv/zeYvH+9xTJNPocVENbXxQZL4M/R+as+ygUw+O2EbfHNNUEXrYStGNB5Y4m7OgUuwetouiQJjWkskDT4eagaq6RQStXXb8rSwRAJfllucCYnC03dMu88SdkV4Zy91+XKuliw+9m2I0lTRQOzoieeQOANJR13T7l2zLcdT14g0VoqY2h2+aq0Ygx7apwhgEgmxsFgF5h7+BFhLEo3HbYKHICaL3W20jf9J+NQg3//7zv9svgShLScjn8bk6Od9bzsQgCrw1acaeUGfCPiUjV
 3iEYYekw
 fc0w2GreWcFt/wDG7bW3yfQ9JX1MfJmjBUD9Lxw0SCG1T4XlWYAiaGIti0rtbNrYVKBKKE3UHSsSg5BT+JruI5RTDtRaShTyzHxIjt7Cx2YlGzrENJw8YlDerXNrSQhHgUAIpATxVvhoDDb1jWtaVRIdJAB28DJlHXurCCAnvz/cq6FpUBqLcnVFOsAVqZtOPT6Z85pHyWHVpKSGUIeSaU+KrFQPEO+jt45BJ2cpIal5KTyH5qwXJE2lPrKFerOW2OoWbcxueNFfQXeBhzefXmUs5VJq+I9I/mT/JC3YnXesBOOCKWa0+t80MORP2EFyDlMQlssr+LmP0pKysFrLmBMrAlhcIV6S5a4IOW3cbrtPnijkdTf+51fQk095fe4No0FNDAIcYo4LaKanPDZomLqluLrHTrs0SAx/PugTOxGQc+ozaVIDpKbnZ+9HXLt/JwJrERSzRcsw6MLN3/Aex05Xpz+xHDp/UR3sZtegRNy0j/0bZltzyajaoR4mbVe1hy8vVKOUS6Z2le2biqrBcytgwBV72wTzJyDZsoA4rTd/G296NgSPHz3GpzTNk+LJ6bkR0QgBK08s6esRL3K6ZQSNHckdksUAMJy1R0/Kk4MHiwd9LlmYGUBVZ5fVZ/gGLUxGMOrBVvhAkz3aQvuTbLqQcdNHiVv48dMURogCtQWv2ippmoGykR4pfoGnyuJFtDiSEQZqa75CSrfM2/XA+Xn5X7NgoNHqQZej+X21zPVYSDFJvVJ3FEaKc0NwdHF87nrZ64akH5fdt+HHWvZaFSV8vSrIxQyRosgLiRZ0e7HyP4dk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joseph,

Thanks for the pointer. I looked at the other thread and agree this is
already fixed there, so please drop my patch.

(Franklin-Qi was my GitHub nickname; Signed-off-by going forward uses
my real name, Shuoqi Yu.)

Thanks,
Shuoqi Yu

