Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92259606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 13:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESVPeMFF
Received: by kanga.kvack.org (Postfix)
	id ACB7B6B05B4; Fri,  1 Jan 2027 08:31:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA39E6B05B5; Fri,  1 Jan 2027 08:31:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E0846B05B6; Fri,  1 Jan 2027 08:31:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 32CF36B05B4
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 08:31:34 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B6B501A0CCE
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 13:31:33 +0000 (UTC)
X-FDA: 85607994066.24.1F3D67D
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	by imf30.hostedemail.com (Postfix) with ESMTP id DE24780009
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 13:31:31 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ESVPeMFF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of vineet789thakran@gmail.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=vineet789thakran@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798810292;
	b=5B5Ox7GSj/smu78H9hz9J2Oc/vNavfo3CKFm32ISxy2MICif9L4f0P2itTPO94hzGrYWDz
	xEppSuvVcdw7hZjUPB9S7s8OiX6kN1HWbyDN80yXaO22yiifE1FkVrlnPxjfCWqjJZOzbp
	WTJnDrIwLFagEExQLP+bqqFv10TuShs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798810292;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1oRrz90xBWEqn9lbBB42oea2D08yg5jyNYrMatSQwRU=;
	b=UTBnCJItijOlV2VNt0CaBBpnU7vIQtvN3b/R/ml5+yh3feuPW+65KTWjAMdroP0hwSS6P+
	ahIfQowOZVDm/xR6Xp99TnjFFpaTUu+3BJeD586I1Y6F3uQClbaOgIcS5q1nh0gb4XKQsc
	mrgW6l+sVeLDito+pbQWMYZLmygpOLM=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ESVPeMFF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of vineet789thakran@gmail.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=vineet789thakran@gmail.com
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bca557f9adso1724457a91.1
        for <linux-mm@kvack.org>; Fri, 01 Jan 2027 05:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810291; x=1799415091; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1oRrz90xBWEqn9lbBB42oea2D08yg5jyNYrMatSQwRU=;
        b=ESVPeMFFUXtCnB8AERAuT2o0+XVk0FFGRwIwSrtoeKQ05PsFZpRKEgMJrLWHIzV3Pn
         tteTWKNbAOnSOMhppqmtrLrY/DUk6WZUHZvfilbWvmm6vxqEDpaiH10FgSJ0Fzlz+mBq
         kHIrZbfVgFNaA0+JiHNmCZArdznYDE6h9LEZ0yeOB5PV9low7fUdcULacmYndQ3ADnhv
         rqEYUnLFsfAt0FZJDWvdUPXVE5m1C3yhU3ZwiORFsIx5wvO7g6UpwXwjsgCQJjNaMAUo
         hZnF3/ia5iooR1i1UR8VhDXqS7ufgbTYoXmDKoSQc5/MiC7AExSAfMrhm6UclJEY9a9m
         pf4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810291; x=1799415091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1oRrz90xBWEqn9lbBB42oea2D08yg5jyNYrMatSQwRU=;
        b=pu18kUwkch4wDbmbpmiBChSA2NSLkqjInjJDOsOfc2vPot56ZW5dF5FObubUzrhGsX
         gf0jAuazufkyxVUWpCG/ROfmQdws5aOFVu497HRuOfhuRJKRWsnwOtPthThN+eMp+d51
         jrPclhyHZ0mSddwRgiKjAINIE2IiNxzdyxZ8InZngcZBHQVnKD5CcedxddLu9wkpEl/t
         rXSF4LktmVerPE3tWR/24JwM2STHlPO6bSCa0ifdMXfd1C+yah/LmRFNH9YrIRYH+C95
         7BsVApF874ahf64P0Xa1XBU/U4LXr9cv2cbUjIHQQK9qaTh8cqi7Z7whFiJt9xhPrsXk
         IDsw==
X-Forwarded-Encrypted: i=1; AL+hErENhxLAEwbqY6i3cmPqFy1bDoGai7dG4OcfirbfA0V/WFYe8lyI5r9Z9kLWKp6xcnUEbmsVkR1btw==@kvack.org
X-Gm-Message-State: AB4q+uHCiDgmPfLnDdMgEG4ZSriVEoxyHssrPCR9yZiMYZj1TudztavK
	Wm0LRbbPFoZ21d35CGiRWaIIqAGB10bHkEIatFog26lyLs3y9dPVLiOHGcPTVPiz
X-Gm-Gg: AZFdTZcyvFQDoiPGhYNwFXofLAcM5mSZSzEKg2PsOp1wUEhfRav2fOg93cdQm3RFSx5
	5yfG7BPrTjZOi1Rr+tX+t4aDzNhbp2CVJ4ySXKNwDBJGFpJruJzBHxNOLxW60ojQuKNCotSeXId
	LblIIzl6QGEoxxjPs7RvWnN866hcdmvYZzDI8kwBycQItA5c2mr7v9FFQIX3MrmdcrHuvlaNP61
	QWoL08RBIO0zg4CR5rUp2WqAtMMWOmiTQrXoMIGHVNcNWigA3cyWXLFLH2cWPggRE0HuwmxQBGB
	ofNEYhljDbDLAtyWUCDkcwt67fcYinB0qhyezWBpJSqzSUspB62hXOuv64D9R7+iS6OCpXRNTQL
	ipyq9kLAgB/xJu+UytaHY8d+VQVE/Mm4aUBBpaULaKUnzHQHdSzxWioO+h0Rk2JBtTy8tx009Fz
	tMZGGBmcndbkNNcRoREvfeNzLsUAClPKOveCO+o6WugDyuAEymVoXdIO795HM7xnb9EuMP58U1Z
	M7JYpJfXmAMJqsECo64ZH92xO18u/GQtuRLXMIY7DXd9tWi4L46rR8M2dqeydyh+jfRKNYp/V3B
	oAUHoubNsyfXl28Wtj9CNHS/RNEwkmCudjcETICQ1JyzNXeY91WHWc88VBTMHxq07LOEFhoVR87
	sOIpc2A==
X-Received: by 2002:a17:90a:c2c5:b0:3b9:48dd:29b7 with SMTP id 98e67ed59e1d1-3bbbaeb582amr27205503a91.5.1798810290692;
        Fri, 01 Jan 2027 05:31:30 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm21629960a91.1.2027.01.01.05.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:31:29 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH 3/5] mm: kmemleak: hold scan_mutex while freeing the kmemleak objects
Date: Fri,  1 Jan 2027 13:31:23 +0000
Message-ID: <20270101133123.749383-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222161059.2390225-4-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com> <20261222161059.2390225-4-catalin.marinas@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: DE24780009
X-Stat-Signature: 8mecxehyn6fdxudsawf4wkdknp8id14s
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798810291-524806
X-HE-Meta: U2FsdGVkX18TU6siwHSByePYqR4Y5YovPaa9QWnqnvJpeHtsse6kPObOsspGvKM3q7PV31A0Q/65Yfn8Jc+chMk1ZzXYATXQRPJt+ohtrq+NLr7F614x5gDLIc+/TGA8IaOlcya40K2VEZAC+qkzAljpL6K2kyw4S7XXDYNmMLuui/c0qR7HntJGwhcTE+A/YraQWn+Bwr3vQ/rPfKvvEFw01IpX/nzuGSdBhCWGWWKTH1PijOZ1Q5Uqh4lZ8VwV3nxGnipjb5IS3XX5+N12kYW7PMbsiH6XQzem7YXQtDb9MC4BTW+huML/97VHdzYUQIWq/Bgvtz38tKBPiV50PC1xiXVnZ8g+89dPZ4V2aBbNUqUkvKq4/c039M6X/FvEE1JJ6UH2Jx6nwejRMesn5Ybtwrov25XpgqeydRt8edlGWRY8B12isdEwHzlWm7b9uqVM0IZBJcyZs/cpAWOAkUC7arvlCWwd1wC2PKcwt06SZ0Ks7x/EnL8ro541NOzOu8GUuAlfKIHoF3gDtx42hAFlYJFsYZoE+zhA7V6YCVhER0eHlYRG/3rSa2pWt2fJu4AcSjHnz0K0s8R5YZ+w3NcUuEzV/jIk9gaubeJZhWEehEZapCTxUDbX3N3FFEzd4nJe+YvoHT70dkJr2uSB4Zy6bSgdddOtsCckVGsOtlxGyeF+bgfzdRm4o+qXPePCJcxjwsrwHSzLkrMTtbMiEFFAq3788bfAVjChpyj/vJIbeDdHyw80Z8F1jVo3uQuFWrA1U/d3rwAjdgm8ICXPi/cmBxk2AQt93BeX/jSKdlklRr5Dp2ZBRNttMaGRWoyx8pmh0/3+17T8sVDUbqEAL+kJs64klTjgmOqOTYGh4xdjKuibtNbrEy0gAtOG5i4NLC2TNUx/zdXjpK+74Atp4vXUPrjNv5Fp5xNRMt/KwSaNwy55ZgkrxKD+7ssHit3t8SWC46od00FCQmLVdxG
 eJy/zNNR
 nnmdABG+NUNjdpWd6lZSO6zXVvsmX8CuJThbh5aRF5xKoRgQYsQN8SOV+8g7XeGzh70u4YZoKj8KYJz0MLfldB9XWxFP/EdNDogGhHiOYKgA2sLgB2lwYP+4ZyTJiBX6G3o7oKsri3V0jO9VbhxFjXKZOJ/k3iLy5bRHaT5OX8h/+dDZoWNFL3nFvAMJ2fnVTEF3H/SFzfzYBcVramTBlPvN1rSB26QNgzGtmU2qqlsT7L0P7VzB916s9lr6E2qyLnTtRsHg0hnntVIL+CVD8RxTv5PedyrU9hnGS0ziAhTOwXjEWW3DKRk1rkbI+8vr+I2tRenXb6vQDmQ7fixsM65j2cnMJH3e7mjNRJEqsPNqrLqnSRPsKtuxuJ97uBEwIvyTp5Na7EnIkIQJWCfYo3sFz5xgcpI8tFnFNQtcaKk2kFCbK1iXherj4MY0jfS1yRAkeFhQRkVGtdMSC6MJ9sQtZANN+mZFj9Z7COJjBdV9UKDlnuQs2piAIlQSJ2mI3kto2v45uVEmWJgF+Yy9XnItMyngkL939M+rqWl3QHauOYOhVHVTUSJgSfbaJLn4SmXOb+ZoYLDnxq1bVMpMjYJFYzHrjKH2+OnThMbm7De9+A+RrpijBjs6T/K0MqZ7+AYnolp6nXCo8VclMPA2fx6EviPXsSt5Lz5v1TWxUImaIHTQbnHuMBcIELug+ZKbZMs+BqzvmMJ8J/mkqLWCW8fBsIkXWmfzr+SlhPUsuqAilDx4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 04:10:54PM +0000, Catalin Marinas wrote:
> Keep scan_mutex, also taken by the readers, held until the objects have
> been freed.

Looks right to me: kmemleak_seq_start() takes scan_mutex, so a reader
can no longer walk object_list while __kmemleak_do_cleanup() frees the
objects.

I only checked for regressions, on arm64 QEMU with KASAN_SW_TAGS and
lockdep, on the mm-new commits before and after (216bb802c3d7). "echo
off" with concurrent readers and "echo scan" writers, followed by "echo
clear", behaved the same on both, with no splats or lockdep reports.

Not covered: the race itself, where kmemleak is disabled before
kmemleak_init() sets up object_cache.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet

