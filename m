Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D385606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCXuISHb
Received: by kanga.kvack.org (Postfix)
	id 469AF6B05D4; Mon, 14 Dec 2026 13:28:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4408F6B05D5; Mon, 14 Dec 2026 13:28:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 359716B05D6; Mon, 14 Dec 2026 13:28:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 124FF6B05D4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:28:53 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0DB1340492
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:28:52 +0000 (UTC)
X-FDA: 85543424904.19.0E1D31C
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	by imf25.hostedemail.com (Postfix) with ESMTP id 39915A0011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:28:50 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eCXuISHb;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272930;
	b=HdFbPyaeMjV5cehvMTlT8KQGwwooYV9JXzF6Okg0X2QyqlENYkMYeNYKN4Uwf5NpSxPLqc
	Ne9OQdscXYA2nmi/FvKXzcwqxVTXZj+y/u3wtXVJhW+qeP49XY6C4O16m7xEldZ0/vhZwk
	7p0vb+WiLnXBYJdFlFOX88jaWf1Fx3I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272930;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qnIMKaXS+dWPgeyO4Y0EKNw580INVS+2bgqIM/wAMcM=;
	b=nF2h4yQX7yhDqgFecnlrrDg2BZJ43YdLHA8XQtVGcGcnf/gMZKv6RJi6SSFjY+TFC5R8ND
	Qg4jjK4PkkMHDlLyUTDytqq2t+yh1ME+W9U+LtB2KWMvMDmz/lVwmZ4GOJvoTIKcwMc+H1
	fzWIKMOYuXqnQDoqs/bcehlh4mZVHpE=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eCXuISHb;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b56fd1ac34so173194a91.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272929; x=1797877729; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qnIMKaXS+dWPgeyO4Y0EKNw580INVS+2bgqIM/wAMcM=;
        b=eCXuISHb9VFVDarBJMOKf9Iv60jInh+lrjVDmvLDS97r2HRRYxHF+T92pB9/sk5ttM
         m83jNFVtvqGMvUgA41iHE3zdtgWWmH1jkLCBPFoBXzNykF/p4oUJv+Y36bsMuZC3B9b4
         F7XVP7ccSNqtCGeq5owXJmcclmYaPM8cgxcmYTtozZkZF0IknDA9mOisFTgvs0jx9P/S
         ZoEBUyab2Jx1sdFad00s32DjAviDF7RAjG/MM3VYrx1RSuRVjuUhCKLOOlEzzN7ykjN6
         cn4g0yT3LSCRlem0XqNceO2kupGbXM3aCeYsLGCBl3XSet5pY4rGx6rEY9fcHA3SU49n
         x54g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272929; x=1797877729;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qnIMKaXS+dWPgeyO4Y0EKNw580INVS+2bgqIM/wAMcM=;
        b=iemTzrIOET+7d/cTkHwHa1IobyUQav5Um4pj1VCwSrwIhyDqjuwsNK0vHpP3cBjzD0
         F8P7dCy7DEjcc37uogywL0Cy8BQC0e2YpUZyLfENjOssWnBAmQiT633lg4+wiyJ8Finm
         VhPK2j/NJ6/42c0E5AhohfiWGFpqAsJ7aX/ug7zLnuev6AbIgZ6lQhKEjDaZzfMOF+pa
         6BIN1FuS1PYr2Fqp2fWlhfo4R9mr8k5ZzxMR3wiZLO1qBBGGXGCF5LE86+T/gyr58fYL
         qh4hzjuiotde8qX/9T0fHXOyZjqATxqc/2Rlabv4GRaIU7Ffl27vD/SNtRgE6ouBGuYv
         zxFw==
X-Forwarded-Encrypted: i=1; AL+hErFkPfNj0LIr5HraB9y0mzyfnc9XX9jAPI+flY04SKFyI2Clj68QxjvRrFuvltUu97FjOYya+0UbZA==@kvack.org
X-Gm-Message-State: APuU4Z9HgK/N2t2L5ZaL7apQwi1wY63DJqJulYnovFdeAr5DMsZ16oIF
	3zb/RCUs1sqMtAojRz1bGAyx7ZJl7l8DpDlV3tcu5mDutHFGGpsAOwwt
X-Gm-Gg: AZFdTZfRyB/shplGo96aQCf5lcG5Skhxk2DXLWANEEUBqJ4J1NgE4k96koM9U8z6ydc
	J9ZtU6dyz2U7ObZPUifpKLTS3sqKr8wyAe/hU6KzzYZn8n7ZTvyNAzADJXFPgPuZigXZhgu0MVF
	Mcz3VBdIJKqdUqW1Mqd9y3v5bSdoTp0L+iqTCeahlgOWCD9E5GrwLL0B6vN6xIMOmSVjyaPpPJZ
	fxv8z9EIlsPnrH2S4Fb0vzGGnQhsSnocizRM3sUYKYaXEX6zmXoQcjJCe1bg+IFCxMr2F77EP1v
	W/pYPFuviuD2XXwC8KQAdEloOeCac2bjW9YAsSRrvY5NAwagVP7iM3P5wQiPPx+xe9Kjux2nboQ
	/Ycx8zboCZ+HCJD9NAOXJ4nCdHhn4wwuJV8tLS6BIR9/uM+y0hQJnmZu2WD6zr9EvSmBlfcjuFR
	BICEym6Yw0354xisuQH3zZSAI+cDcllZ6Fl6BTWgtDMve48h4xim54GL5aFaxOb5lsWo8sGSmGj
	KPhYZFzmTe0qyV+0j/NnLv6r5A+O7epV7ChJCtqWSojA9Krbmvb3C0gBsROn5hXCDYbS1CbXnKB
	azFGxmooewXdp17zDKtP0VEa9KmpqqI8xh6xvh/ADottOt+YHdFHt7JBNaM/7flvcPbp/yIpkzx
	ABdSur9OmjxIFODGA7hHLsR6AkYD0muI3rZm4ZXUfNHgfwIcwzdIBq9mXzRq1I2A=
X-Received: by 2002:a05:6372:4587:b0:401:e4c3:7fbe with SMTP id adf61e73a8af0-4268b91b16cmr693543637.32.1797272928989;
        Mon, 14 Dec 2026 10:28:48 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 3/4] mm/damon/paddr: prevent address wrap in
 migration walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:11 +1100
Message-Id: <179727157118.125.16985240232662714689.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-4-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-4-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: hm764wa1hqawgc1ttzkk33xp8uwdi496
X-Rspamd-Queue-Id: 39915A0011
X-HE-Tag: 1797272930-797817
X-HE-Meta: U2FsdGVkX1981UTQm0+GTSM16sfxOzBIsEEeERGemQCCohUKodl4PfDMT0aQ3B0sqA0r6zAJizNbJV6HqVXfXuwtF1bt6Kfk04C49kvCobuD+L2jOeajDSTWatPvttLUl6gQP/OTA1+jRLCvONxYT2/+YmrJaaOjg+ioJxBEq+5NMTAQ7Z9Oxg9B6utSkg7eRRIXvICSu7aDgEGs1N6A84mg0EPU7n+rAaRDwQwbjsKndDpJ6Mj/W5TLFUVbxfqm6DnJ+XPA44m9jB5o455UE7BWDgK3jRwNTUaGQmPnUnj91rSRZF84vX2cAY9sfHrat8uzYKECtIuknBEIUxv+VG+/AMvWpEa+YX23cY8/pqmbQwBhyXXOjKePq/PXL6687xp6QuZLxA0wbxDYK5Z23uVKp2/xtGPpoqs2mrVMbDEXMYfQ/OV6IPcM3jH/Xm6dLiCtMHK+4nPSmsaVnf9aMCDuaaY8rH4brS6lYsNRb4GAExvXjzI4NhdohO5qsuZ81YvnLRJuDxGMELs7B7WoghuBY8+QVwn2m1JhpdNRRN11J/a7AyubXj8+8vG4eKcWY5cBLHDioLhAXaDFZiP529yGJ496jiIgr/kehaSMKhh5eZOJoL18Hcgwbnxe78fWxeCca2Tltx3CYDU/3uKxPs+6lwSMvQrDKVcGoAgk18FHXIOa/4QqUWRr+fH4gThLTsLTXKxpkAl5RDGdS4X7Sbq4i6k6FAZ5477TavHjTnfSab0rITk7gddNt7STHOU9HuSOpd9BEWwE1pB8gChcz0M42rQmOHaLb3ult/y7zhORfgQ4BVZ7nLWL69gCfPFBfNej7D1gVKGEC8vSat3hILFi/wqy8fu3evGGv0jmaATs04d2wkKfXCHW4cN46WWSvg5VgRPJDFDOfvoRZEIKzA23gNV/1z7HuaJ0fWHTDw1TCRRu94keCpMCtpMwcMntchihHhKK1moF1aL2Eqc
 IEOcPYva
 PDZHkSseKyUtYtU3E3b5pDbg3ISfL8b6cQ7ZQGrUuOF47UCMJpqHUYo/SibHmXpTbpRCioFHwWb65kr+Riq3PyFVCjIx16PI9ZEShaw9OXdxIRLTqbDMq60CEVuU26tZS1oWeGPawm44NY6HKFTSrqNX5OGCD4qEx+V7TDgQVAs/chxlJN5jTgyhtUZxUD2q/U8D6rJ96HRUDt8cmBX8rIEJtBMk+g8Zyiyb/TIPVJgYU7iHLybKXJAbDj9RPu8DcsBSRTG/Qfk+hyrdXi5F9u5QL/nL34/w1LA1FIvVjVmnDBEDUg40O4HQswj7PKjCU6O6jFsfZBES7v3LSftJ128X2Pa7wEVLdk/oCkjs8Oq38IXe6wX+2gKvM4dQWjjuBYvxybhLHhH6AILubpaQvXSx57MUJOrXojvffeOHRxetEFUtE24EDgvm8MHcIvuijaifNVs5dE0y5YJzsOf1p/UXIzdht9mBPcTDtgHVly8So3XKcsa2ccyAOaspC4OFF9szSfVxdoceVtmQppN2t+2VJ9/2lfHt5pKxyZsH+2xpLe5TR1Vm4LV7knqPfmkW6BY9EM8LfYm+l0YGi4rPjA3cmBUnXC5HZDLohYSLFd8waCcn3NQiUh+LcoyCZUIxcBAt/Tyq3fj+46Sth/RA8SFLUSi5DLxqcM/2EA8kRBiqEG/8CRKU3GDiKGVaw+fxpgpO0DjJkD5W1O2E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:47 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

