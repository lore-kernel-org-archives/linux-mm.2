Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79840606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8GnA3JX
Received: by kanga.kvack.org (Postfix)
	id 91B796B05B5; Mon, 14 Dec 2026 13:24:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F3456B05B6; Mon, 14 Dec 2026 13:24:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80B206B05B7; Mon, 14 Dec 2026 13:24:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6340B6B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:24:51 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5AA491C3CA1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:24:50 +0000 (UTC)
X-FDA: 85543414740.06.724BB25
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	by imf25.hostedemail.com (Postfix) with ESMTP id 754D3A0014
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:24:48 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=u8GnA3JX;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.138 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272688;
	b=BgcyFXNocl/mgfM0yzZp9LtejW/UQxU0bj/uIs2Kmbq4SDaRBFCCSDSTRpgTmYnxggMlmr
	oYzrS49EKR4NKUgOhAIT+ZaVOlMaPzJ4FXCLiQsfSW+ISprgX5/4RDeFvol1PdLbUKWe2F
	tQ4ddmQ4Yl35ItJKoV4N2K5nAiN5HWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272688;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Hi8ItEm5rSll854PpF7YNcQoQzyEbbIH5hkKycCDDo4=;
	b=eb7ccDsK/ZF7CXV53+hP8IEqTFc4djiDn5ki2h/6ma+nS7CEX7ABknSVAO0MdBIJNQ9lI4
	9/2ONw6uM8/70LStfcjyoJIQ7VNWUTLO2xBGSNu45WoDWkmNqVxJQYPh0v8AAkDRPDR9YH
	a8FZyDjEjhEmbcOofvy7EzMMD0jNta0=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=u8GnA3JX;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.138 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2effa00323fso16019705ad.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272687; x=1797877487; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hi8ItEm5rSll854PpF7YNcQoQzyEbbIH5hkKycCDDo4=;
        b=u8GnA3JXL8Eik+4iCWcDM/He8K0yWPVzfVtL3Palblx4BIJiNZk4r/7tf/QGNsZMv/
         Re+DKp/nyYsHovwqCSsruvH3L6J6NMjzLjIp3diAVerhNy3Lk91uy/CPt0fRDnuvFNAQ
         T7bnP1AyWz2GAfzoTUwGvsJhWwYRElpgivmZtf+4bC/PmNcjwqnGzAk/RkleRo9Qczyf
         Zkihn/6uU52f7wCKjOxbPzLhc9pNSvWUJxaVlyM/Q67K4vBDP793aeV7CxjU/eB1O488
         S2tFukNEt6D2wx0yXELIHlkEs3ogYBxnc5DUXGBwIa2PmMgvryd+tWTshGsvtoMY68Qq
         oiVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272687; x=1797877487;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hi8ItEm5rSll854PpF7YNcQoQzyEbbIH5hkKycCDDo4=;
        b=Rk4VGjBiZfN6th3pQLomEJYgOZEBkV/Rv5SAbis6T0S7wR4jeWFKNU73gpV9fjqIFq
         eojK0GaqdoqoG/jFM6uHppfKdswP00H8yvoI+jfm5Mclzb0qP2r/iSQ03tXf1dFFtviQ
         kg3JzAGLJi5vauE0sKDW4yt2UGOnYNeB+P+5cfVaymFmcmQJnb+W2nDIPmkkNpmTfUPm
         7MlMC+mAzWKoWzuuqnx3E10VWmdnEy2tNe6IchJLS0UArlwUgK3pO5fyGojGntVaS6/U
         W295m9yMSsUmu59E8jreodWmQEdliQgs53t/XqiRD1kH5EkzdsxLRRkvZJYE7i7uiznw
         7fOQ==
X-Forwarded-Encrypted: i=1; AL+hErGzVD7xP7Vl02Ch+HU8GaT3dFhR/rftY0uh9MH8xkCVXg3sJ2Cydsen83tQWmppeIIXQViJiWiSvw==@kvack.org
X-Gm-Message-State: APuU4Z/SnsMIr3LvRwTJhGRNre3bq0Pu7C7R8r3nT7RpiRCzdEk6UfHo
	wtCOh6Wh0MnwIxJxgTGgZlC/JQO9df2zsQKiDRTzObZx56KqY37HgDB1
X-Gm-Gg: AZFdTZcpcKyxcvwk4PhRYDs94wCeW2KLi5LtuHKMDgyC2mN6DQW7zDDiv1Vta+GdQm9
	cd2R93eekwHMKohjbESiCygB1p7PVkqpd7bA6HZs2NeGf24T7oLvb0LHQu6DLtWtWEMIbzyiZi8
	88B11Sz8CDTtcPubL4/MrS4oiW4jSzQ92l56C7UwLUAD2lGmKxvyPS8jN+YBN5lqT9cU4h5dlBY
	K+eKI0dIikYFKNWwlgkmjIuJSiWrXz60JpazNy/gG1XTihFL4PkaV8+FZO/zUzQb838OXyMes5f
	jf6yTxOs9TO3QZ7g4ayD8QDxBUNctAvWDrSMPQ+QltIMeGqL/hJIMBJk9F9hBz/S2Ct3j26z6pa
	b9x4dydBQZ9Q5VeAfOIJ/5CEXBlQFUcr+reb12tgoabz0SyXmnppJOpsJutL99FrStep8mQw8aR
	jUXT7ILRXgn108JehXqxOe803W5Bh5hVVVXKSE02hYRf9Ys1H4Pg5nmq5yikwg0r9EW7cQP4t59
	YIl8U6yEkWolutWs3rY/jp/gpQA8fbIKyJ4Rox6Js75c5f8MOuARC+ifmD3R+UeUVZjCNf8o9az
	5s6l0PajsSfc9Zgbjys0Ge06B4f325RC9TA0PlqFDjpFVgS2HvrShrmrF49xWhA5hkIua2tYTaL
	eG8GHH+I82dDAqr+N91OgVN2RKHEDBedYk+MlJ3C3OnOJL2+v0zKq6XyIhWpO6Q==
X-Received: by 2002:a05:6a20:748d:b0:40a:50b4:2a4e with SMTP id adf61e73a8af0-422f467581amr6246450637.34.1797272687147;
        Mon, 14 Dec 2026 10:24:47 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:24:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/2] selftests/damon/damos_apply_interval: handle
 early access_memory exit
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156615.57.16967254910521103137.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>, stable@vger.kernel.org
In-Reply-To: <20261210021206.112209-3-lienze@kylinos.cn>
References: <20261210021206.112209-1-lienze@kylinos.cn>
 <20261210021206.112209-3-lienze@kylinos.cn>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 754D3A0014
X-Stat-Signature: ktixy1echu54t5c5ux5bf4bwnn1gpfzd
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797272688-71066
X-HE-Meta: U2FsdGVkX19R6a208RAe0YsM2IvqBjglflqQ3wBR2K3gBcWvVKxstuh+G9/Ob0oMIrl20eOcxdo1lEKZ8HAh7XM8du7GOWyh3J80Kf/RmvTQs96fRQ4YW46KDEWfj0cAnvQIYUxrhZX2kUXYKQG/DNiW9iOcqMOGIw+rUhiEsA2hoaYOHqX8PpsI3fGcxwoosw87T/BR/TubJ4tqvyc1kM2CmQ4rRRojlMuAYMMhipyIwa/CxWN2dWO2g6/ezUAZYATkOGv1YULJe/cmISp9M9ODBaZMwy6bRqrEPnK0WMJD2pZtZggbHujKuAsIif+UYF/emXQTNYraxnkt+x1tH8etEKP0cPpKUj6mCV3yl+ipyTsJg5vmN8p+Nf6jcCTF7Alx2xd7x1xZIHS26P/7csjOxFFVzODFJBJ7mwFc8j58L4nnsV/vj8krT+Xfmom3eFVv3VLYLt8Vl2aqUlK9JZP3dergjeZa+MqzdL/vFOAQITnx7dzDXSZ6O9nVcpSBcJjR6Pt6H9/mZyMrCa8zX7BnKmNjCrd5fz8QRY3EoS/M3sTHIX4fv+YpwTo27ShGBTEq5Z/fbvu5SLsLDEepKtcEYxp8MMgVJuKzFyf6DWnl7Nn/sMR8/ex2UZEV8bHUA7MZAqYm2NEmRAyo93DubfM/gF8Y+ulLL1yC3dtI3QYK2or6WO8/XB3k2yZcR8wXPNrUMDPwqe2AlWdb3MPyid8sRJKekukNN9wAWW4HIkwte1YOfQRhnIk6fKUHiHBjm6OLhlMbNQ2nrdOtBWxeuUWF8Efufl9AxB9cYAPd1Ec8piS8YQUTFvU5SuBJDJTJRb1fNhZm9bAC2OAW+bSaoxNUzGLbKpoSYrrWrPhG4TI4/sXzTLMFru3jNDRTuk9BVca5m2CbiJNP9PZot9nv3qjzvmtthArh7w/FtdADyefCGmQQgYqrFnDy4TQKAHRu8miHeS/eRDvwBc4woGg
 WhkGjuGB
 XaR4rKCO4Ea8N+k9sie4Gkn3zPMqQTDm5kTgt3B4wUMcP2nYoNQlliisz4SR3Qkktg5vFTR6bIvhCKRzFlk+jbjIaC2GyrN1Ua4uOpaN4PKJJOwFVU+1aHd4J+z7Q0D8fb0m0m9UJQKjIwOgRGysnoobxcpYUbvn6NY98vwuD2ppQVqor6dnlr9RxuSn3yn+rwmteZhdNPN0WNxywhAmUy6/eO2Kk1eL/IvtCubUCQAUeMYHXjIN+RUKk3ekDkO2xwP68pzimy1fIZp1d5dz7UAO2G1SrYx7ridH/A7/3e+Epj+NUBXR3MHq044MRPSE49M244zfKvrDXnKCheFqsQMGEcEdV2aMyqkybvFvDx9EFSfakaJTQMPrKkXAvWv80yAX5rEDDdDiysvK5fsQOBiIAd6qBTxDV40zGhScj5LrguYRzBH+KB1152RQdNv7FM7U0AXQZ6R7bSvTzJaZtDRcujrnW+r8EYP9/f82W4ndlN9F0Y1KfEz39ONFi2blf3Tf3sPtrKHnSYfWTOuyMX19QfCbhMi47X3Z7Vf0UqM+kHzUic2GLzCzTieLnOw+wPgkrK+HkZnZBceObG7pduD5hOHabpUX6Tzefn3YrRq5rEctiCD/5euhr4sIlwXeHkZBe52HvIxrx4Lr6QyKZO2dCti/d+70guVshhZe6Vr94GMz07C9Up5j6y0nSfNrihanhjL/hj6v106UK/KBgUiIXurS2AtHF0m4D7Ch3UoAGZ91p6ehAW5KD2iO5hSfU3xcI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Enze,

On Thu, 10 Dec 2026 10:12:06 +0800 Enze Li wrote:

> Skip instead of fail when any scheme has no stats collected.  An early
> exit of the target does not mean DAMON is broken.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

