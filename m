Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EECB1606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SccBUWJr
Received: by kanga.kvack.org (Postfix)
	id 108F96B05C4; Mon, 14 Dec 2026 13:26:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B9B06B05C5; Mon, 14 Dec 2026 13:26:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F11566B05C6; Mon, 14 Dec 2026 13:26:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 827F76B05C4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:26:42 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 248ADA8DBB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:26:42 +0000 (UTC)
X-FDA: 85543419444.01.8D0F08A
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	by imf11.hostedemail.com (Postfix) with ESMTP id 387FB40014
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:26:40 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SccBUWJr;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.201 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272800;
	b=sTNL1DQMRBem6eTulmUP+ztCxDzoPScdyBNFcnHJOehOOvOadsIGGe4btdqh2TAgNfs8/p
	0SiuRgo+ghkanmvsF8Kvw59WSlEztjHgZG2GgaG6Ta8E9tHmZ/l7hCQLSUu5AFYXRkP84E
	5RlBfaNaMbso3mAEFPoqPHmfOhGc3uo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272800;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KZwI8y/CnBt3BfOw3yIXxCV6vFf/EX2t8OyVcWB+qZs=;
	b=JW2ZSM9ML14V7KNFEKea4PuGjLXtGfJ93ZYl+w7ZMfyKLX0babQdnJMgI0qZGGL+pYX6J/
	iJE8kdxRXZkYcOrNa65dnDrhCZu67zioor268wBnahdCI3NnjfAC7yVIeGSd26TYnDYST1
	A24J6dC1lfMzdiQ2coufUj1hHPRwWHE=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SccBUWJr;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.201 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b9caefc1so536335a12.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272799; x=1797877599; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KZwI8y/CnBt3BfOw3yIXxCV6vFf/EX2t8OyVcWB+qZs=;
        b=SccBUWJrcjcjYICEGh1kFO7PYtnobA7SYrij4+aD65a8XEzrQ/sDUitscKJK+w+AHE
         PfPg1qiBx4KDxNP4ZlliQXbXR+Vc5H4qu8oeJaRwIdvrEDGGIMgj93UyFu1Erpo/5i7e
         5YAxNWDayW4XpIXTtSTGs7ffSbBmTbfCKkAbMrPITgCvUyZvmPN6f6UMTekOTXB13PEo
         ya51y+X7mMLDHU5hJzCkfqWJugRVVD6/rnva4bdgx/REhF/yRRCYYqPoIwhFp70aExhw
         JYDGhgIEQ4hn0081aqPFxX6huWoQY60Dn/6ZpSuJwZskosDWeC0yB/SMTqZgoxxtYmR3
         KkxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272799; x=1797877599;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZwI8y/CnBt3BfOw3yIXxCV6vFf/EX2t8OyVcWB+qZs=;
        b=Bui7Yv9OEjtoFhcgr2YeG+ADtppurdxgKVAXd/u8xi300fw2XVXejOcupRnps4iYLC
         iMo1R3iT9Vh84xb6PJC9nEcWvCrBjXIMP80IBIyPou1pk9vgzMZzHW2XPJx+gVj2bE2h
         0eRfpjPFJKoGvpMG3D65oT2oZZAsy90UcCTKr7/zdjY634JOapM5lAS+ggxmyD5GoHM8
         TTQONICT1WTALDDlo/iGJyeXGO2/YTc/wEu020LIkAjTLf6DMjK3I5X7eyLG+7lwjHAA
         xKvG+4zogHwdEY2trNi1pqUxbQ1c4CugUpsWCV+ZqepRj+1Y7RbNuXbxVYdwf3aSG299
         3x4Q==
X-Forwarded-Encrypted: i=1; AL+hErHs7Ivx32yOQ6++qyiewEvGOLX9lOBXijAI2niM5eyTj59dffzn46v9gM4GsyEfIKlTbYAuHwdFVw==@kvack.org
X-Gm-Message-State: APuU4Z/1Dsf5KuqE0lt1a+BeVu5X51baDiBhbWAu4nQf45DPpaVbIZWJ
	c8PbD1z9HQizJeQPxFl6+UyxNaPA802vFk4e4QGpqK/NX7Umnk4V+esFEX4y2Y+D27O8Hgwc
X-Gm-Gg: AZFdTZdoQkiFyagsxKR/ueb91PaZkX9y8THKev1/DPG4dwHA2Lvnn+cscWYnLd9oPe+
	y/MJwxJTj6yUGGC1Xf6XpeHE2SB50VcrE5N7woJ9lRm0CiBjZuFSF7qzzlpvkUiKHFuz9iVds7c
	c8T6O8DCCkeilNi0IxeTCctJW7MmeuB3w4HoLbm+nnnkyNmejrs2n0PME/xV+mcNv+xHIrWA5nt
	PKtn35TvYc4ftaVZINBrQeu3CCETpdaP7/kr4bADULivUK72ZOPtGg5zBUp4nTo1oBJtdeqqH/s
	U5gaAOgX6AOKYkTq68gQhMBz6w7j4T8NBwTWAOf1ismNHU04K0QbqcrYECUrFw7516VEOMr+MXT
	uVLcz8ueZMkp94urm6iy/qM6XnmYBBndRsby5nwcr4sZP9G3sXaMmgYxaRspdoT1dcDWh8QIFcF
	oqctUn781Zp78PeloPwDDIZnB6JxkVRi41S/oFlOLSeR2Dw7yzZlcbfb6ts06ECrqOiDbs4xF3K
	ynrLRz+thiSd2I+22hvdTwxVpvRMDRRAqFSdQuYdHg/VSUqmKpROV4G+hUiPMLz4ythq3N1ugyx
	6DhkKvxY8yYdZdVAALuwgrngLrs7YM7dv3zTx5GmU7KUwhwnsQq3/hqTYoKxKBxvDLTbZXIQmgW
	hRtLf4fB5AnGNfILI08y+q0skNYpqkeFg2VivNxlebxT2Bgn08xMW/chj7fp8LumgrOXzUMnDZ6
	ozKfia9n8=
X-Received: by 2002:a05:6a20:c902:b0:423:fc03:6a35 with SMTP id adf61e73a8af0-423fc03723emr5006137637.85.1797272799015;
        Mon, 14 Dec 2026 10:26:39 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/2] selftests/damon/_damon_sysfs: support 32-bit
 systems for size range
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:08 +1100
Message-Id: <179727156848.89.11423796210870872997.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261214081531.501398-2-lienze@kylinos.cn>
References: <20261214081531.501398-1-lienze@kylinos.cn>
 <20261214081531.501398-2-lienze@kylinos.cn>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 9ocx7t1k73zunti3c6uj6u6o4gkd4h8g
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 387FB40014
X-HE-Tag: 1797272800-781681
X-HE-Meta: U2FsdGVkX19b2H9SHCK3cKnc7jWwIQGESNdaMd2FJbJge6c/Km+WQ2OGm2FBwmF2SBEMORkqJyytsaem/clGksIAzvogy6k0V6MK6FhTojmtvo7rD8bg7HwLVtIyXvrQYbQDuZqdz98kg6i/+g4qjFbV5XUFA4yDsoJHSsU/oix7DWFUrGkWOT9tQDhz93QSExz5e7z3+1DadCNWoKgsB5z/bT5KL+F3tZWzRkVja8adwFIP10dASkYTnIuREmRKe7jyy7XpmtWSXdXVtTjNX2emJ6JFlMLGMVYT+fj4jcHYqE3wuT2Q6s/CDK8VPQuDZ6vGswCM+SRJpHi2nlSSxCKLC7ZR9KHbEuZ7yYAWvJg6/Ik632quIJkhgM8+woZYsxBctApP3SbJEDCjbAAzv1LDdbz+luy3GaxnNN1K2jD1XuWGjUSQmP/OzyMpOXbWsIhh7w10jxybFhLoWi7G1n2FBy0L/lsRykspPYfJABfu8eRjYiVrGCe+eNpvbXbXdBJEYfBQeBVSOsfKgIKQvb1J4K4OC+CI/BBTArz6N8/p50enoZeSVPLnwR6eaQfdt8jwT19TJ1w+fU5BUtdBNV7dbU3KzJGGGm4iUchzfdDUDVVcynLsfhufh/yeA/ya08lM1N1dtDbYgrwxvFl6IdgzNhP45sGI1DN/xkFv2MLVvUjWNbsrivD49UBdNcvetDhzRCJmPMW6b4bmoVz4trOafI86AjDv3weGuPC8kMyH90v4uFOADbd8KQOrA4spHlIEcE/6jV5XxlH4hG5mvbERF8+tX+eCIcxsebfI52U8PItUSUyiz+LV2UfzwcNCGJrecV21nXxMntiswCRB0SsUOjGiW9q6HzM27F+bHLNuILqHD3MZD7H7oIof6WEmZONW8dzZJz1rmY3JaVtOiVlrUw3qaDboVPt8PRG5B+UPr61DBwl6S242irH/6EYVBAV7hfa8/X+cZbCwaEL
 GcqPWmwo
 x2mKGcK+vjjcZn3LEJiwEFICw16jdATArM8cIOHU2cGQgduTMDe+h7ictO2SnTWwNj2pksss44+Jw6ANVUkG6aJJilKSEkIz2Qrg5LpYmtYfoMh44yfpgp4rlyDlyRyz4U02Np75uKE+BWHsHWZg7CDp4dh+hjDqqV6+26Tg/ac122ZH88WA8SJ0GVmDi69eMkPqVeOlMrcFygvFR7Mkgew13Ry3pHuBLR8IWftQIFfHekf7DNu1y/37AU1Gya7SLB9e53e5zGnIMBfsN5td7gH7HP1vJZWnAubeb4SlP5TFaXM2RVjt3siBZn88oHA2shMtw5zwvNBMUX5IgGYvK2XxVhDIUf5c3yp4NnPNZLu2HG6tE03AqYsA+gv8tWSOMxIqIenRx7uToeoPX3lvC+36tGfUhTguwzSMOG901+kdO/qkRs2BnpgkH9YYHIJ12DpkXkSmYirJJlJB2wuErRPQzrp/LOVLvUi6uIsXLylPxLTZhPmkJV5jBEMmBwnr0n+7uzmlkBIgcAADiXPh7w4oB82VbWcTSPqUx7Lnaj4vy+SAU1EFUM7CAojuWd3E1ufG+zYD8aJCt7A9igDj4SAqSoVWRFkq/PN/pObbhZrHJiaT6RE56Jg0ujLzjxYk3DQNYsPCsGtKBXJEYhWHCCp5pWnNAJYE52mF65G11ec8inM7yQu/wMDM0UfYciYB1CFkVhX7KOSVqs20u/uYLa28tkH7g/WgpKSUwKDr+nQJq6cgEJpZzcsF3BtnSx51tne9D
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Enze,

On Mon, 14 Dec 2026 16:15:30 +0800 Enze Li wrote:

> Set the default to ULONG_MAX instead.  This keeps the old behavior on
> 64-bit systems and lets the tests run on 32-bit systems.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

