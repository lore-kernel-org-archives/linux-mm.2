Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80324606A338
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jvykrFUB
Received: by kanga.kvack.org (Postfix)
	id A8C7A6B00EF; Tue,  8 Dec 2026 15:10:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A64646B05B2; Tue,  8 Dec 2026 15:10:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97A616B05B3; Tue,  8 Dec 2026 15:10:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 77D8B6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:10:46 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0C7D01401F5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:10:46 +0000 (UTC)
X-FDA: 85521908892.09.24BB8B3
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	by imf08.hostedemail.com (Postfix) with ESMTP id 46746160006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:10:44 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jvykrFUB;
	spf=pass (imf08.hostedemail.com: domain of efeataguljob@gmail.com designates 74.125.224.49 as permitted sender) smtp.mailfrom=efeataguljob@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796760644;
	b=UCkcWkPzmsugfdior/nYcgRFVvDn2xsQw1GKsoJgeOHUeQtcHX0eH30U7gpPDwaK3nMMlT
	NALFdpyoUFuTxbnq7XHZrJJM9fx0WmvWg49sI5VJqgouNiXfn8sqOpzanRcLASYIIhdxcX
	oBV33tKQK/OpNqfh26h5PCMYx0k1KJw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796760644;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=KLRKyY1AiAPXnJvi+/QlrjvGD4HzqMH4inZr7ty7tvA=;
	b=YzADNCk6ldt2CnZzVWvJJ77XBq4yCrBfYe4mkMR1aManlq/wBFqa5S2JFzVE3FqgyiVxik
	0m/aHLMLIKuz/MkSM0Hp1eA4Cqh/Eu1SPDCXzkjBBK0vkeE/UZQ6B/9/e15Q0AWyZXLWwx
	TFx21qLDSn6J5GagSjKTpah5DCXXpWk=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jvykrFUB;
	spf=pass (imf08.hostedemail.com: domain of efeataguljob@gmail.com designates 74.125.224.49 as permitted sender) smtp.mailfrom=efeataguljob@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso252367d50.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 12:10:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796760643; cv=none;
        d=google.com; s=arc-20260327;
        b=dAlrnk+xRvSjpgb6xZ4Mps8sRSEI3mDk1NQOnM/HIfAXHyj5Ygk8vKmHoznEpFs9hu
         T7G2rNXMqMU0jhVtxinKcMmfRcK7dooMTU2AN1wEk4/IsRZ8GAdM03uVFw9T1SSrC4a3
         EQJoX0y+7cY5S9BrJ2pjj5TodqhEt89oXQx1rMA1j4xSOE/bSnnuzi0J20Bvi9P8ioE3
         KW1G/MvHYPTCeaiBBoU325/xCKWsRB+NlpGlodrvrO9PNfoCFf6zcPtqlaDtvsRly4QR
         c+LYDSUhGcQWD877jJ9rlrq1HKSyVNTnqogWifHH8YC4sG6Cx3ryn+TFuzlzc+D7obEr
         vJDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KLRKyY1AiAPXnJvi+/QlrjvGD4HzqMH4inZr7ty7tvA=;
        fh=/YSo4zPMimQljTCmFsXUdk65baWGjuXHirN64BmYG3Y=;
        b=H/kx1cFQWfB1ZHTe43FyDArFlloLJqiT1CBr7JqnOPeGaBJa0qyLieNTzxCTndcbSD
         RWq1ktuoaHLa6YJSx7zr6TF6ZgmxVWavQH6CAiocPnuUqnJkGdnwZTJpyu/JTlsupqE9
         eAN1FFCIuXpHaMHYlHwbnnpxV8fa1OQ/+N1CZBY9pzAspc6gkRlvqMKbg2u1ejo/Sl8r
         EojjfY3aFgR6eKikn4flW8Al05KRGxwXkRLCkgkbGCvylhEjC2NNVUcaDSlyz6CDl4Tr
         n7BNBXsg8OCTFB0/uF1yMz97zA6ucoZRIQrDl3vkf5HzXJfya5xYOso7cnO8hP9ip7Dr
         1c2g==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796760643; x=1797365443; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KLRKyY1AiAPXnJvi+/QlrjvGD4HzqMH4inZr7ty7tvA=;
        b=jvykrFUBaggZ5dzWwpR9TR6G3vTZze1eWWUkiWAsRfbgBLpyKoCiHv8AWHR/0SAlqV
         56d0OSUJy3tMvjolib2EDHUy3WBqL0usVv6+HnMB2T3k9b1KskeYNwOkt8HPvBrf0rAj
         35E+Sjjhe6OmnWrrzQKYo5fVOXHVVusj859xA2vHAOvpuMSmRDm8+6kwFHdimDqdAcSz
         tHwpu6pmFTvDmVlXnEQzVKLdZCrEOhop+yNPNNnuh0yv7KKf87jndp1K0rcBEGb+TWmn
         jX/iL9mK/sJhPwh0zuaJQvwEcKyFgxgrrB2g0XXa+bQtCyPb73g03GGRDNyKX9gvc0gP
         iM4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760643; x=1797365443;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KLRKyY1AiAPXnJvi+/QlrjvGD4HzqMH4inZr7ty7tvA=;
        b=jLIflGrPS2bGSLpWBJPULahrMbNHY5n8AOSE3pWx+KOBgtwroT+lhtL+70gQjGWjLB
         Xz07cKx5d04mQSva9rzM9BIzTDJrWUXFohNI3nE1D30OePHU+BXOQwN0JnYMYTt2qAi+
         YNw+THBhEAqnD/+ecGnSYSPqmqsL0ESrlnFS/OyVtcg3PAH2Fr6k5yMSgRwQG1y35fHj
         m3EHdKqdOjeOI4xLjhTnA5mSA3v1nT3iaecfyNwKeJZ2AFghex31lo0lbdJ7+EPEnzeE
         u5QpkscAyVkRxkIhnZi18ejP7pS1YP1o/3oxmin2p1T9xNM7JnO9Xj5RwysfdVOIfEjU
         4dcg==
X-Forwarded-Encrypted: i=1; AL+hErH3Ce6sEqZDjYkUxz3X4okI3kzatDJZ5IS+EDyLE+kjGtyZXy7zmeHWtNiRYgzmW/k//CTBsr4ESQ==@kvack.org
X-Gm-Message-State: AB4q+uE6Jeqh7xNWjsK9qCeVpHQd2FldSwWceUb/eCzo/T0SidY/hqxO
	KcMk9S9gQ/y8Dw3UMHrwbrP1iCP87LWlHQd5q5Dr/bZqKtXLTAnf61xEZterlRJTATG+b9ZusEM
	HIA8RhGtxBtLi13NmXxjwqu64UGRiZmI=
X-Gm-Gg: AZFdTZefwjkxZTttOTr/UlJl7CEhlSlhMOn/m+P6IORrd/ksTVbuA6iAzdbbUZGuv4t
	d1l0CZw5TmHynJxkWnixCdKpmmz7tQaIq0aS/HpvUF64ZlzI4VREp5hXpQeT7C0/tQJe6s++E8k
	i1jExmLZlte4UI/zmQ9+jRTtdVFW8eW3fFDpiZqULyJLPLxlXwHbgcmAZQIs8lUSa1itdzVtSGw
	eP4jWgYXXUs0YzBuHNKf4Yka6l6qhCC7uXHYtyYtt/Q82NfaE1E8zTYqmTsHtmUFxStzNckAOM6
	Ms5rSfAUA9EhFJzO6iy/Nit70coFIm+ff6oGxLrfx1t16H59pkXKBTHWBQtv9TlfN3bXqLbxV2o
	9Z2HqrKOyKexHx9s4WFTvxwTMEQBp3NSF1lvLkGfuew2DePIosdXWC4LGzMw=
X-Received: by 2002:a05:690e:80b:20b0:67e:4603:e7c9 with SMTP id
 956f58d0204a3-6802db2e7ccmr40982d50.74.1796760643435; Tue, 08 Dec 2026
 12:10:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?RWZlIGF0YSBHw7xs?= <efeataguljob@gmail.com>
Date: Tue, 8 Dec 2026 23:10:30 +0300
X-Gm-Features: Aa3M54p6PhKdanBuUZ9sJiw9G4uhqrak6yT0hakMhVvd8aTYyPPDVM9omC2dlk4
Message-ID: <CAN6aPnzv5aWtwwczjnOYEGuoCXLkZ1y89Pz9Saqh5bbowz=iGg@mail.gmail.com>
Subject: Re: [BUG] KHO handover hangs when memmap reserves PMEM
To: chris.bainbridge@canonical.com
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, jasonmiu@google.com, 
	pratyush@kernel.org, graf@amazon.com, ran.xiaokai@zte.com.cn, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kexec@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 46746160006
X-Rspam-User:
X-Stat-Signature: 4h3qbf9p4zno91w8rjj6qxy9u3kodxun
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796760644-451158
X-HE-Meta: U2FsdGVkX18MrnrbJ07yy2W2GgFx/oIqb5BI+dp2YrfsDG9/bSaoMh3D4aQaAwiTNDm1jce2McAce/jOgifjej/LAwWwxb+dmoZp1XBQQokpPd6Uu/HCc/pCVjmjvw+ob/3/WFsDor2ujb1XGNKw4WXssRYqneYUVl8zxtnwj6KD+f9eG3mKYuHEVLj6IgJ3LEdsrlQOj9gFvLUhE5JDFNIu4u+iOIpy8wGDsXTB7dQLYyjS3HzVxAetjMQ9I8KD90mOd9Xz2/raYYSCkx7IRxsKFa1FESM6laeWjTNWNT/ai82Y2gvETv+YneH02/Chgfi1wMN5Lkt8HnsZtmBsq5S5eJSEdmIH414xKYdSvZ8uNLOY680aAaVSyuu/PrVMBKgyKbgEky1HYWH4CcB/iM0Wnxi41UeVW3iSHh8l1h/nGgz1kzrG3+afG14JzUV2VJSVFWKHfwXmYdZhx0+6LlDuZb37aETs4EWeTmKX1ayrmsI2zbMxiMjG/oEjcnJMlQc3mfg4EPZMfpbkYZzjSdpyxzCiV0CCaXZK++/3MVsiykWQFc9Jnhq23wWewPZLlKFnPvtSQ9y510T6kGrx0ocejvhwLAIqbY9Iw5qyPhw/Xh64VgAnORShE+YXB+pbeXHv4kn/5vj4Z+uT5QcKAHq1v5dKCikrGXxxRy60d70Mx3cNCSB/Ua6etumo53I9fyQVHpEp8f2wwkhWsaaOft9wPUYKk+3WEM7DUYKtICq1g+bdH+T34Y+17FV+S/4iHdnOXOh5rjELoErmwZ8nl0vQpSFzFxe84ddYpkCl6AiJ3KEqjQbaoRAObYgsePIZ0Kv77hG5sY+4SPB+sMSGwFwAA2SsqztIEizwj8NSod1eFo6vHP+BLcG/23tObvR/XIawwroz2BRzaPEWyb9lEIJissFnfLyXw4ciUeX0hUuVUety7cjSpSwBTrdh1CkItnTd+sKlxlLvqvuCOkZ
 /kwI2BKU
 1HWN8yZ4zEFK/iiq+Qpp7XeAJZthcJ8hfA+UUKMTjQYLndzsMCTJXmiweXb9+p0BdyIdKbc8y1v92P21ka1XZ3+XsD8iUnntNFqccUclwEfRHMlqwPrEHyt6qOoKzrWNKZiH70kmjUlWSAJwmwmiJIlXGpkZNXJDSZpMlBzUNuzUPRBofMGbNFRXaciPsnvt9v5KOiJU3EAVF3KWkNHAVPY5djQo/iHnH4XuyqRKmqegKNUHzw/80b+550N9xZf6DwGLDC3/x17MtKTfdBJQ8da1xGrvFils3gYamzGGh8EqRciIQJkj6nVa8EZ545bCMT9G9acM3/6XaEsTOISbw4KFBwJMW9wt4CsaWRrRIoIPG2Q1/tvLCnVbUpKQqYGCwlH8XQsuSv1EstbHvq3v82814EYUeeFKx58AeGnpm4yBDdVueA7wH04uLG19XoFo8nI2sWmugruj0ttsZ76HV/B7r+qEf11js+76Tkn1IcVjd2iNSdyOyPb/di7veZPCQZ5E3Jdjw4r5EzF1zPJLdjT//lT1OHJXGj5V7AOhaEN9CeLe8g0TAKIoGhWsw+HY+Jp9CcO9bCj1cFNpk3zJxc3VrxEkj0a6K1qpmO7w6wrmFENxLPWyD26nLPBndbRXP5eADciObElz2hfwmWIq6AuR0PRsUOhhDwD5haQOXsTdILSU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

I saw that Ubuntu 26.10 disabled KHO by default as a workaround.
Has the upstream handover hang with memmap= been fixed, or is anyone
working on it? I'd like to check whether it still occurs on current
mainline.

Thanks,
Efe

