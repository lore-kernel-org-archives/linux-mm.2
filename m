Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66681606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KykQHc5M
Received: by kanga.kvack.org (Postfix)
	id 774386B05CB; Mon, 14 Dec 2026 13:27:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 74B726B05CC; Mon, 14 Dec 2026 13:27:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 661736B05CD; Mon, 14 Dec 2026 13:27:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 438EF6B05CB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:27:42 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 53148A8E00
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:27:41 +0000 (UTC)
X-FDA: 85543421922.01.19CAE25
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	by imf18.hostedemail.com (Postfix) with ESMTP id 6930A1C0015
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:27:39 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KykQHc5M;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.130 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272859;
	b=io1mi8JDYCraRAbSSJGrA/GqbwQ6mYjSlu6EYZAJmCUrpJQwJ5FEXhcSrIFO1xmcZPuIPy
	wrMrLFNG8Ll8aH/A/DWkC3igyqti+UMPY0J2fRLvuI7llyiwXM3P/44WUy2WReR+JHQ3dn
	cLfAdZHC6CiTG0cNQEPEGsodivX3Sf0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272859;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DWiIscwh8HoiUKNnh0DRG488kz8ooS+ELQMyipWaYE4=;
	b=Vhf66LejLDm//lD05v6NkHoMKZWyQRTDpWfPapZdsrHdTvob90X+Rkq0lihZymCBbCEBwC
	rbtM4ipk0IBY6ZZhebJEojofI9u2D7EB9hkDgDH3VUOK7mkixnfzhzpsKWCqYVfTfUUKDW
	cepnREMtdOwQtJS1U6zHJmRHIVgFq6k=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KykQHc5M;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.130 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b53479b094so170629a91.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272858; x=1797877658; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DWiIscwh8HoiUKNnh0DRG488kz8ooS+ELQMyipWaYE4=;
        b=KykQHc5M5zmamvEKEgDqHXSwoKZkjwrNaigth4B13e2PRz5dCHVDQC+9aK3N+Uvq5r
         I4MSPqOe2oRtDKJpmes3fhlY2Dd5mEigAxTQWnGSSX5A7mJTt/j8t+fQjgMJ8Q9HJJS+
         k88DpJiiPSAVz2W4US6qT9KcLjZ9uwgluF2PQiOD48hq/khZqAhxvdCENwM67y6omTDz
         O6wdZmJkYP7qLEufZ3mW3wW4sv71/Y6efnDfzWB8u4XQ5nrurMqaggyZE+UqPkdq5jni
         w58AUpKSb76bkyvCXFuzZHobRJfn3upoeTNwmg53YNATMBUjvLPj+shR3fK3GXAN3Kun
         Q5jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272858; x=1797877658;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWiIscwh8HoiUKNnh0DRG488kz8ooS+ELQMyipWaYE4=;
        b=KXSoQPmmc4EtpFKQFEpQo8A0HCYbjxYTrMSQ/FDTuWXQIP3GN4osM2sbLG96u6hDHM
         YqvS+TBHGUH71ZkJADoBWfi1LusL1YXsvw1XxBbqB7qXeGjb/CprR5CiuafIn5dcV/Ls
         VNknRZ3J8ivj0U7o4XJhtG8D4uZsr5wYBii4t/Izj9jL0rXlwr3GblYwq1ZrZH0MoSkA
         kgQQ7e3VKJEQny5HH/bq4Uev8q42kzqdRuJPoA/VracLGT/RI9rJ9vYs7cdA0Oo5joSg
         +oyqfXxoGneGB2KyxFshrNGalFYRS4aFZJxKi9JwTkN3yz6cnkf9DoQwutT2f2hUcA8t
         hc+g==
X-Forwarded-Encrypted: i=1; AL+hErHVN9R6i2KXj/rO5q/6PVJRpkujSH8FPWvH0ei7qqQeo64zzTP7H+3qQsWZorR/BOsO/nJOrzuIAg==@kvack.org
X-Gm-Message-State: APuU4Z/ZWZUq/s7h5i88lGHKDMEXVG568pKVh5h+fLZPp/R/Tdn8BGCF
	PLRlaCmnBgNzQ0dSdNEWvE1q1/22/UIIWgkQDrVP1NHBIfFht+THWu/K
X-Gm-Gg: AZFdTZdbCskCh1YYXHEwNmMSnl6nGUcnM5BKM4XbaTJA8KmFkmJrtX+AA8ILrtpYYBS
	cRZQuE6D84MSAXBo+lK7hB6b2h7CiRfbczoK/itrewns/wlaCheFTmQaMGTc2PB1x3Vs91/iCJk
	wDoSqZkzxzp4XrzItW/9JddndVILulbsTOkfkV6bT9lPoOFGsgqA5WXe8CdgMYRvmDKJO4KDogl
	baA+Lp6S1zk+IEDl3NwrYBjmdqdXiUxtv+e6jPCzpPdlpPEoABIG/IK+cgUfb4IVOQLrisuWDx3
	1XLiJ0tM633Np7lzeylJAysTnFCF9FtzYZ4pYxjMpk0t6GXXK9BvuPc83ODaOhTX2uAxl4gy3/x
	jx3d5zyvSf/SX/Y8Hl++z9w8ukW1jNbHhsT6rUu+kTMVHx9XpB0gQb0UJo6Tq/k3ei5VkqwxeED
	TFnM14paPr8DUhXBcVKyBwxuri55teRcTqE/3g0J46q8uyW4ztC/i2SSkr1fdgNdVSqyYya7/9S
	6BPiYyRzVX1zol/byzf1VWWz3jNblFqTSiHLUpEP2K8a7T5plrP/gtCBhg7d4ZKZi5BcFC9R9TK
	ktOo2R8FodIb5urAX/JYxWajvyLZr5ateqrxSqbFtd9KfqJP9G2w9PuFm2HBZLnMm8yzPh7xabP
	DoInaBcpwnp/m5+Zoq4ONC5GZqBgzaKwxgkfDoZlg7Z/WqmJNMWOGdMQBSXb3mQ==
X-Received: by 2002:a05:6a21:2c03:b0:425:6871:4846 with SMTP id adf61e73a8af0-4268b424a07mr674750637.28.1797272857972;
        Mon, 14 Dec 2026 10:27:37 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v3 3/3] mm/damon/api: clarify node_eligible_mem_bp is
 access pattern-eligible
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:09 +1100
Message-Id: <179727156959.105.12170670520961034462.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Brendan Higgins <brendan.higgins@linux.dev>, damon@lists.linux.dev, 
 David Gow <davidgow@davidgow.net>, kunit-dev@googlegroups.com, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev
In-Reply-To: <20261204234637.93274-4-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
 <20261204234637.93274-4-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: ebcctzk8ek51tjz75rca6oyofkfzb5he
X-Rspamd-Queue-Id: 6930A1C0015
X-HE-Tag: 1797272859-299805
X-HE-Meta: U2FsdGVkX19SAYDm4x/hXaLIT5VpdeIJvWeYfv7C5DPe4BDqsMKjtWSWzNQ1d2EDYzR8L8QOroUdr4fvOhr3XQ90magLdwWp5gEBbgoGvLF3PTaIZ60X6/rBHH3toe9MPHy0UevXfArMEC02kqHTuucWQcaesLnCUcQPdTZj5PhFEcwg+Vm9M3T10RhXlrBiX7tOR5rrecCPRhB9fhIdlQjZserXqJ/ONq4un17Du2NN0eLp1Q+s2kIAAk6XOezrI2t8xBky+isfGZnpBcjgP/8eWOFRCCthzj5zQAYYh15t9hjIwxuSFTcRhHplib8dOxyh9LfpkVwiSHRczqoa3Eb3uHF3TTkDQVMtRTORz+17Zt+7ihDWKm9Z/+77Gxa9rwDR574YDt+FsN3tjzLNNtTvFc/gPVbck3OwdHYf4U3MPWDLgrjx1JnfNdD/5TgZXJ5fDOJhPKzwSxOK3LURu3nv5td1s53XeWR2WIEs+KsqO1cAxsoHG87dLGUJJcbmmUlo8uzDGH9nrrgeQ9cCUX1Kcc62kfsD54eX7qcOJKI/lmq/0VUCxR4fwvZ95nr2vFQ1QVufrRzcqazc2kh3CPtWlBTSvLjkYBv6MFFpqWmF3alLzJwE4qchQ17tHBnhm8m2rX7/GfFOFmZgGjRWZLLY9YiVVO7AO7AMbU9FdV0WYzJmTXCmwknXOoPhYMR/qfAhdVe8prTASdI6jO0Ueran+0oRO1MTZPLV5tj1U5OimidtP4vbjaLCV/rrYHkJx32W9qa8tzBCTcFvSRgP6DP7Jfay4x+SggKZwmhYqwmyrs2AKt+ipSLeHrJ+hRxd37N1a2BO8ixDH5zq58kBxnT/FITjkMjhVKE3Pyf/IpREUj3XSsaEshebl2PbqrXMZTWH58XhgPRyMF/RTKjkO7EcDxkix65UaDV0d1hA4lsiBgYUIXqtOqoRdjQubXoDsuvJjZ4VGbfkiY5RjBh
 vHd+deUr
 0b0aTWDEoG6ITx4EL0aGGf2k7lzohRAjC7tKj5X2NGQRtGsKPMZ4Lqffk4BHJ9DwVKp09EOW0gwfNZpVR3BcyfwMK8YXhjrUda1aK/N4UU2/Q1FjoS6s3GTEXUNrGEGZAGCBoktNPW1wrWkTqNm6RneBPbunzk7YYYOC6agE03tZHJzAUExUnjJ6tR6e9yT63hK+b+EhLRXF3YAvV1vSLR5LkVrC1WF/h+lHjsrwqF7WtcDh/kpffyF35HqyZbPl5pYKrFmpXu2P5VuZ0SSlsNend0FE/YfNfk8D5kM3zA6ZWQdJ2GQb24yEEWWwOGLzsjiCHozb4pjQLJID+bFl7fl+Ijsn5WQyYrZp0lFDWb0igGN8u6bSg4MLHRVIkmE33nJALSIAj4+GmBT/5eLy2ewABGtoSIn+QlcZYx2U71Jiq75JkpB2WA1ay8zwIsEGsL4xjZZkGhuAUdH8es06EAwBeeppv3NToMcFV90k2DtvocmIN25hskaV6AzdAooJArOlrOhxxnwMY9+DfVlL13GMLjN4ncgqeS0cBU17IkK3pwhGKaitqG4OHITBnbOeQjhyCQWOkbnDfDHJDTxrics475n6NYNVq3CyUUzm4xRXt/7ptzWEkz68ENiJCxW5W2M6zb5PAMzLQawwbjtyNTyNHgZPoHnic6qhdktkvf/lr2SunlOHH0Za9HxBKbKi/tzADbfLyZ/Qsy6dNrFXCbAvKezLD7woKiQNZcoqEF6pR5dFtkYDAQ4aCR95DFcRVIDPnI3wMq6Grk4Teo5afSDAVV00AmLad0Jeo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Fri, 04 Dec 2026 15:46:35 -0800 SJ Park wrote:

> The node_eligible_mem_bp is for memory that is eligible by the
> damos_access_pattern.  It doesn’t count DAMOS core filters.

Thanks for clarifying this.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

