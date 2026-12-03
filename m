Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C627606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:32:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SCkc1Enw
Received: by kanga.kvack.org (Postfix)
	id 71EFB6B05C5; Thu,  3 Dec 2026 13:32:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6CF8D6B05C7; Thu,  3 Dec 2026 13:32:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5BEB16B05CB; Thu,  3 Dec 2026 13:32:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 38C2C6B05C5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:32:01 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A90461C41C5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:32:00 +0000 (UTC)
X-FDA: 85503516000.17.A9BF286
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	by imf09.hostedemail.com (Postfix) with ESMTP id C0EBF14000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:31:58 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SCkc1Enw;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of heyheyco@gmail.com designates 74.125.82.41 as permitted sender) smtp.mailfrom=heyheyco@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796322718;
	b=EyEh0TerTfjZEeG4vFlxkO2H+i1zOHKiTcVkhWsiRnjErwx0XdGm1Jt8LQwBHY0llms2eK
	pGeaGNW+7lkVlXBSV40kIeK0nE+SaZ95iaYxY7OtDha9k+FA3rlQ/Yjg2WVwupQal4xihQ
	5azryeb/LwMo+DwtwEoFbjOOLLksWxk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796322718;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=inme9VoR90A3SmgjQRnJiGLZDOVvpskZgo7DZs890g0=;
	b=mNBgIK5FBnB7zEhRlpcM1E4g68kem5pXgqvOPO+RZHI1vt12UOMqinbNS+u7SaRSi1Ld47
	Y+JWwibpmeXCuECn+NrUiOD9Qphjx8BP2/+uFogN4tFyngbiOhWKVUJJmyb1vYHyn62otn
	sq4DkO0+Vgi2+FiOxoq8AItwCCLO/N8=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SCkc1Enw;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of heyheyco@gmail.com designates 74.125.82.41 as permitted sender) smtp.mailfrom=heyheyco@gmail.com
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so133033c88.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 10:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322717; x=1796927517; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inme9VoR90A3SmgjQRnJiGLZDOVvpskZgo7DZs890g0=;
        b=SCkc1Enwvjs6MAa0jVJMaEp07QDjJMze+Zo/FipXi7THI4cDiiVlUN5y9PlcYdEKhu
         HpKsSl5p4UMy9Uk2jl75iE0CSWImkfCdpm4Pg5fVkGDCAaCregSUlbImwyFB5W9JLZtU
         JvVuqZ0qTOjcOhZW123vMeC9LgR3PbKyrDfKxwtkz7Ul5+xh3tcEyOH5ONKPjDD+1XWk
         N5JyelUYcEBCXbcRCSxtegkt4PAzLfqQXIR5/nexaBE74EMzHV0bXaDMCEzScYKIPe7q
         3l7393WMyNlXq4Ro/EII0+79lljzDyeIMuqmlI0RKfUAqGmxlXCLzinhkr79qfwlFdsL
         QtPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322717; x=1796927517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=inme9VoR90A3SmgjQRnJiGLZDOVvpskZgo7DZs890g0=;
        b=egf+QKIB18JUbN3SmysaTJ3JyETsRORRQOsKvQYaJzfGZpH9gq1ctYvcqaDaPpXF28
         m4Q8M2m2QUxBt5AzOkuQjdltBu38WPrpRO/6Ud4nVsZSqgZ1yTFzE89dujbvZe2hDxYU
         BzNV2YAfGf6xHs5fgZy/Q7fSCh31kWs6xyvT79tM0YDfqyXr1MDva9ZGMIntWwfmjQ7C
         G6cK4tzy/tMPXlum18bwxmoBURFe/G2G6VL444jeqskLTqZ9CVtyfYLkUIMtwiou+15Y
         a0fAhOVmiFbCj20UFgjbsfw4a0JVgIN6uldSTWbs5rXSt1zJ/Ng6A5ZTM63C3Rddv4gU
         loGQ==
X-Forwarded-Encrypted: i=1; AL+hErGN2k14LD3OHcCxZHdCcEKY1o0Bk6o7BQ2S7K1C/yRE1efDGrCcQgxTAoNcLW6uIASGUwIvXMBS7A==@kvack.org
X-Gm-Message-State: APuU4Z8M/5gBDW9f+uhO5DKBJyWMQosdmDp6QYrFVr3Oijtc/M6oZ4yU
	B75XxAB9k07GzFxV8FHUlpjOs9K0r0qq1Qb2+zjwep0aq8CFpijEAE/b
X-Gm-Gg: AZFdTZdAedN6DrwEUv4n+wfE1dqXuSywT2fYZ96iXp4Jj3g1Rg+DQK4l5+GzENAOrp6
	q1x7mJCErqA7BaMiC0sD9mLqnEtNe5tXp6KrxhM7cogaqTLQBOWGqAdfXuWMnIxw1HZUNp32hpr
	O4/0POMc2f7HVVVpy8zJTIRptQUlZdD0EqsdOeVRIZAYzqTIVcjPGxXo3UFsqdWH/SHfQM8PBvs
	PuqozdQTQsUGMravFhLz1YoSx7fH7raRwhgYcnKGWJmYPvk40SCWQWjHWUmajbaXhTUh5V+WWkH
	vQ9VQhhN3bImwTf0sbPc7GDZiGKG4FChmZkq6lGfjPoBAvGXWjujoe/rqXGJSSEocOMt4D93bwJ
	OuPG7FBr9yZEdQQWpDzc8q/qpUQaD8CZyjYIRHM+YGvIMCPl/nBCY3aOvnKGKLseyex8dpePBua
	jIJ4DIY58Nny76ZBtzdoyaF52860pHE3vpJ/o1X6TYpz6K2zq7z8pV8o3WrXkeVjCgmgVDPNYZN
	EuWULqwmPm+/ElfVQEkhK3wJ4ap2ju7m6fMm5HZswCw74tmZQXbEWaJ4sp7hjRwRIL75YbPdV9p
	bTlPvrQ9hJsXYf2sNW/C3mAPgvjCv3OqBT1b9O4xo+EBIDUlpNbQeBkJnYAqfaHTXhkRUUTKTD4
	Ds1DMj9KC6s12bzeSVmTR+dz2Juw4LrrH
X-Received: by 2002:a05:701b:4588:10b0:195:76af:b810 with SMTP id a92af1059eb24-1b5972b4691mr19601528c88.25.1796322717546;
        Thu, 03 Dec 2026 10:31:57 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm95971474c88.11.2026.12.03.10.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:31:56 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in xas_find_marked()
Date: Thu,  3 Dec 2026 10:31:55 -0800
Message-ID: <20261203183155.4079893-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org>
References: <20261124213424.2224554-1-heyheyco@gmail.com> <20261126190847.3064508-1-heyheyco@gmail.com> <20261127222110.3755894-1-heyheyco@gmail.com> <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org> <20261129235255.848478-1-heyheyco@gmail.com> <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: C0EBF14000C
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: fp4rpj5mcsumje7pme6trjugjstyejrc
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796322718-162457
X-HE-Meta: U2FsdGVkX1+y4Z0vGt9VxoZCL+KH8ZA5sdeoEjUSUJzdT89yW+K3lH5vnOEPpRnX663yYzd07zfwK/FnImQ4b58ZFRJyb0E+f6vXslESxEmJI1Wj98lelo/E9fQayaeKxfQt0IwIM8RnQwyjhqwAPR8YG9eKqw97d71tG8Y2VYFMXlYHM9Dso41ylfujM92TtzDMNjFJ/2kByxpcOkN4fCJDuikpHUWDRpExWcFnJWvQLTzZ9OQdLzrQlSrpU2p49X9bt5tYIaOz+GwNgFBKC1deU4DOvHDMh4jeP1S4iTaQ3OXJPWEpzRbSdLWIcdqjWnS7RDFS+dEWjV8R4xUTdbjczYwS0HAyXFrOCuirVfV1Zle9ojMm9m8DzUjSCvadceC1uEO4SfT+mDnLxy8lTXv4HAWRiRYxQXbAD3O3d7m9n906qKQQtatQc3POwioq5YRAvcH1SbpRbMy++aJGj/fKA/m/FdeeoKUTMY+myVBzKzpRCCsq9VMdsCbO0TmPEBpm7h2t4Uo3s/WhU9THMvuc+nZz4KyW1zCqf6qbqcQ3+0XXGEvxKjGqdTrxgHyoyazupIWYKhj2NStlD5qNwZvxF6nnE/yyyf0wyrV3WuCVwgq08PwTAExgrX2aBnZtHIxtUMsvIyQWGwD0X8GtrSTmuBVbcIraHUDoFcgbdgRZZ6UcMl1hNwwb4S6K0aBHAQjg7pYWw+nfTFaXA0ZQWwlN9UlmaoC0NUx0gh8dE+vjBJMFi/Ecznm5V3PMb0YYUwXki5Xa8LvSLcc5dVqUdcQU/VO5nVjX+/q7Sd2HGKwMMwd99djCUpyqn9nDhaBJgWeLTZD//qeZZaD5ClP4FYI+pFk33oBBrj/OkCO59M+YAStJNEiv9bI5yVaeWuRbVDSXogTQHCi/zlSoaeum+PIviJA3Y8hbHOwLV1Obgm4tme9k/WCSLRv+4FcrLIddZnRkPIHt366I+uYPXZO
 /Y5mL502
 m7nGGqTSM1H3UXCSQIOgnFOg1Fov2vysjAdwSjDC3uq3R/i8VunwhwIYtsTSmpkmFPte+UJY4x8L/UoKGCIUZxTovj4/WVDyismUOJMWMAUHSBt5UtbFiCfZcRMU8lQRqr9UV5c5cf529/8kG1dQhs8L4txCM/779kaZSZmel9/XpIHRn5qzKtVxdn712Chs5YlbrO9pqoujqO+SzDYnkz3uHsZ/VbdHkzzq87DQOafoWU1FDd16z68SwWzLThS+4brYaPxkfZ0eF5PnC2N004drD9CT70V5KIC6hj/NXUstf3jls2h5HcmMkgYVQB12SQ71IXTTHVk2aKFpFixaAYjlD0242ghG/GnUjGua3MYrBA/IIgkPsOkeFkITgoL4UA9EpkEiQqCn+SPYf9RcVhZz5RTbR4K2G51Ok/25e7nvD/T0eiWxFl1oNaCtm/2IAYgBM3tBLz6x1R2e2Qg3XUNbez/TsXEjYeRgyXCDXR9i+a4AJd1UWvI8PRisoy60eQ1T3bvEhndOeCReTmMIULmptoe7xBdW+bRGPxusT40EKa5qn8xerQcxl3Kx0Khh0iw71VVoF2UPh2haO63DwD56QYtYSXNg2lCKLziw0g1kWsbSeGHfvTjQOKRsWd6+lNoUZjWKKoivNyAD21eS22+fOMQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 17:06:44 -0800 Andrew Morton wrote:
> The bug is legit and your patch (after fixing the Sashiko thing) fixes
> it.

Thanks for reproducing this, including with a tmpfs page-cache XArray.

