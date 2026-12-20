Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80B34606A333
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 21:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=o4V1YkUQ
Received: by kanga.kvack.org (Postfix)
	id 3EFA56B05B0; Sun, 20 Dec 2026 16:41:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 37A226B05B1; Sun, 20 Dec 2026 16:41:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 241D46B05B2; Sun, 20 Dec 2026 16:41:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E89DB6B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:41:23 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5F2FDA11AF
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:23 +0000 (UTC)
X-FDA: 85565682846.30.1851C63
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	by imf28.hostedemail.com (Postfix) with ESMTP id 7EC08C0017
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:21 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=o4V1YkUQ;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.48 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797802881;
	b=bMzgJBrvyDcOkixT/yX+j2As9elkBvpaBv2585EiyY+oi/cKAtnUo4MBHgnqEkT0UqRJXu
	jxrLqDCyJAHaJcwIropvda5rPKReCWLB2gFYPiH2sbnnmaP/wOifgB9dy67yzbcYAdD8FP
	LnYP0iy5mTzoNHem2edIn7WDRJf9wGo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797802881;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jIbWpSLR4ep4fRwypC45aq/azBvOhoMeK2Dthjo3ios=;
	b=5afRa7pO0a0U5DhWRwC4R4YiJxshu7qNkQ0fDNmL+pVF3eDti2jluvJNNcyrFX2Vyt448/
	lJ9Zg+Tw8YIEPbLVV6Y4VPNuzI+9z9GboFMwA3GfE68BV7KzxpCSzzrYssZoIo8wgsxpsN
	VlvxpGAS48zRS9IdXoTzGFRM9yxoJ3A=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=o4V1YkUQ;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.48 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so438884f8f.2
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802880; x=1798407680; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jIbWpSLR4ep4fRwypC45aq/azBvOhoMeK2Dthjo3ios=;
        b=o4V1YkUQ4ktWdEX5D5mh3Dyv2ligL6XqBls1q1BItI9isUeQGCA5tguKHTMhsSrMlF
         XQh0Sod+F0ToV9aCamOyu72P7lIsJdeJImu11Q/M5JyWPAewWYF7anDE7gf9tqxYQNMp
         PvKJQ7BdA7MqLrThQyDYNlUuWlEwO58MPZeu8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802880; x=1798407680;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIbWpSLR4ep4fRwypC45aq/azBvOhoMeK2Dthjo3ios=;
        b=pdqCZcbt4pLPhOvwpUi+PBcq08atOtcwszE5XkcjXmjeE7992vFlOX+8dX+V5hDTpp
         EibX939nWMcY1rmem2v/oEc55Mnoh8HLk5ZBWenrYRMSVnQevgOtHx7bbRJReLs9APqg
         13Ko/25JgScK4yRKtl2LoI+BixxXlC2hlVskEvwkWIRrNnflATzH1xfyUtogW+3qu/X6
         3Ew/guV7/uhJ5VtmZ7aPJvyWbei4uuPuLLZtj26zmaAYlEkIM+ZWOxCxmykfXzANmcnI
         KfUumyMe9fgpITr/Mj1qFMtsdsuHop1+fHmVMTnRJLozuWjnyRn3jJ1z55fsu4jprdVb
         bUwQ==
X-Forwarded-Encrypted: i=1; AL+hErF2fdwfpndMcmxfnz9Uca+HudoIhF+/c+3k53NmQ2BKeYuw/8nmcXzN9xNTNtRgpe92Fqu4zxsRsg==@kvack.org
X-Gm-Message-State: AB4q+uF8N1X4q6goDSCpKCYeyiy2+x/r3R/Aq1FRiy/YBFY4Wq1g19vu
	UvmfxIbXJMuzptXHD9r0BnSfCVd1909Jgr6NEp0mO0sYAZwN17jVfFr7S7OQOm0nTiA=
X-Gm-Gg: AZFdTZcNI6seXPSF+vXkIlQOt1B+7fQf4MnNKHdG0IXbHc/JNwA08FWWmtg3SFHPPBy
	06WgoDZh7Dg9US48Xpm+NGV0DgYF9SZnExuRNIJRO8WUiriOCwh6FKRfW+nGXyGHCC9mOU3zLg8
	O/DFYBJbZsJrtbp77cM1kckChjcJyym5+7WqmNxPRY6u5fpu45ETLV4GDWu6Pr5mRyvTTl8X6w2
	tQfDA1rSMc5oflVhF3a2/9lzIrJSSyUyRYKzbPE/p44GYBZk946+OmtrZW2pUaGAM6SUWKAJ53P
	wbB97x3fyZmgmIEBEEUqOf7dzhQwZsKGKWOb8UFD3MCAkkj4OiZgbPF2NMNOTGgEHH9LEzZLJFH
	Ewsuq94fbPwJUH5vI6xuE0J9mhBpvVQR+AfhfqR3GKdUstir/ikeCeV5PeiJHnI7OFwixN/sbwA
	D8JbvopS0BTPmkZpXXtTgK5hc6f94+JWYJsvdVnWAyZY+mwK16GvM3vkFKFaZMcp6MIsjauranP
	Rt17QS1qBXZwoXxywUe1Ld0B+t6yCf/jBWB/klrylDag5GUqx3CAe2cCT6kXJKed7tp8DhXGfw6
	XtTllWE4bc+Js+jEirPCGWvTJeMmX4l1zMQQFNzGxgl6MDJVqiS2Np51UtKgAYaBLF0tJG5MtYS
	ibk5IEU47vJDjk1C5EVAWpXuDqeLP5AaaV74F8WtqZFGerqgIbu/XGb1DEW9CwZpfQ88Tz9reBi
	XgKVfy4vIsxaxw6hpOtmu/Wb/LUjh7fHeAbSxPCO75WQe/a87Ix5txVjv1vOVG9S+/4t32DvClv
	p0rTuGwSqF6VfkC/iHzlK5f/lnYnuIQsUAdwkFonFA=
X-Received: by 2002:a05:6000:1842:b0:4e4:4cac:421e with SMTP id ffacd0b85a97d-4eef7293e85mr8905828f8f.46.1797802880201;
        Sun, 20 Dec 2026 13:41:20 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm4709020f8f.37.2026.12.20.13.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:18 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:16 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 1/8] kho: reclaim the metadata page left reserved after
 kexec
Message-ID: <305c0baf2b275db438dd4193136b03b3863094e2.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 7EC08C0017
X-Stat-Signature: s353qiautqki8wszu3tz8kbibxcm1pwo
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797802881-765974
X-HE-Meta: U2FsdGVkX19y3gqcdNbv+KfGwCDpo4TKcWS1Ts0ChBV3EFk+TcVh5+G4xwvFf+G1wPnx8RVB8QyyWGN3QgFCTf5L6jBykf3lU2N5+yJ6yN27rli3l6Z6Ttwv9eOtW+6V9WXf8b521iihvSyCXEQjxQxPD1rLyoxl9oB3auUSpnTMH6YVyYq5fIHgTBYCgf/phg0qfUnCHzOyiRX6+NrZ1Ps72xCVBG04Is6FlXcKA2W1M8QBjO9tCDi0yZUnxrOIynUnUrkiRggIOAlEap32dbmKVDtDT5nN2GSSyYFeYoGsc2iCr4sCP6HDE0Y737Ua7rMT0DIQrFl6bdmjActbX4J6OGo/e1vhQYvYjLC8eQSe+RRaImi1aY5DbF2VQKxkfZbwP/f7P2qk5tvjo12cy8GqflIpjDu14F7y6ungmWD7+cbipL2syNsqQXHQO5unDTZL46s8QGlGKdAy/Fj7oXb3DqzEk7X6CaTX/ZzADU+j+Mh43Z1EL2fGPzHzZLfquHgJleHVCD0JnIErt2MCo0L5p01ObOChSVG8ZWBvdQgzxX9uB2BJ3m6utGpYepwP80ZAdgEuFzd4x1gUP9panEeP/H6Ie6Jk3qL/oU+8F8p1OdPCa+4WYmjY0qsgpjvXuIeYwK3KBer8LR6gt/UUXQuWJ4+vXOY2IMW2FDLPtjVe6QR5+XQRIBdmfmc6gp+JyYCIiajrEe5WUy+cbjjHHOM6r6x1GRdvD5MPY5e5UzbZmJoV6eHbIWeA89xiAGKVnOLuAtBFkfRwmRtYwm5VMCxga6ELTsDcKSBq5v1Nr1fnpAQRq5hj5nHmua8dlmZLVJtY53EjeIGbPKqeSyWpB8snQ2BQgmdUprpv/AyMUU+e1ata39cQ7bg9CPRdPrRKyh2tA3GJ14AdmpWLzF9doFEN+P1+35U8vhM9xOAhOK2bqaTXgusAs2ww5Tf2H2fX1bX5TQdhAs4qN8Sa4MS
 vG+sxU42
 S0xwHkL+7QmLgoorwhUxpA4tWNcWhR02mlTOd3afqeUbGIN8/7WPhOy+uiLEVYfO6MaWfr4liynagOFGmUFAXGYC15QE8q8vop6kGih5sIlOp9Sh0+J2FHRFw1rUgerolBw9QliXOjzKkr8AGqKK0rMuhOKhVfweP7y7Vz32AxkX5A+/HD9Z4BOA6N7HaI8xSFeK+RF8UzKtxPisBgR4z3EUJvEFkpFtfK5Vepps/qS/sv4lz5ggvL7FN3QXFhWaNiLm3GrZq8XS5x64r/ZlONNJeGh666VY+luG9PyRZ3cnliSlGzS3n8b3H+H8Gv95Z0D1hMrR2ASQH7z473PTSMBzCFlRWN0VXZ99s7FawTaD+Ci26eo2zvFveTEwvVNJcSPuByjcjkSKrLAgIq4CSSkWczSL6ktCLUB7CtdimroH3WuOQWT9AY9p5+xme6fYGPyLzbHyidE3bwMObIcbjeY6OCEFX1xnvLXyTkuF29HNWdxOCY0hnmGT+CYfFMWYJs+CioHaiCRHq84POYuqmJDoHtzdIsqMf8MxqFLzOvuuMV069J0BP9b8mqVm8LFLUK+k/QzbApgx1RWn+tlddITkKejm0gEXocMo//sLSHwiOQ8FCm7fhl1cN9GoR1ORa3Hc5bbxgwKiccRSC66GR8EBFiiybRRuZJzuq0uEPnTRGegbUUGJgaaxxlXE+rY6ADtYVkWbg0KEdbmVHjMJ942H+Lf+/jaKhCvLL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After a KHO kexec, the new kernel keeps the page holding the previous
kernel's kexec metadata reserved for as long as it runs. It only needs
the page once, since kho_in_kexec_metadata() copies the previous release
and the kexec count out of it at boot, and nothing reads it again.

Free it with kho_restore_free() once copying is complete.

Tested-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Pasha Tatashin <pasha.tatashin@soleen.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..22e4d11052cc 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1826,6 +1826,8 @@ static void __init kho_in_kexec_metadata(void)
 
 	pr_info("exec from: %s (count %u)\n",
 		kho_in.previous_release, kho_in.kexec_count);
+
+	kho_restore_free(metadata);
 }
 
 /*
-- 
2.56.1


