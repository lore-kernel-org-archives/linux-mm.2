Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 070B7606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 18:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+kSUTvF
Received: by kanga.kvack.org (Postfix)
	id 8EE906B05C2; Sat, 19 Dec 2026 13:29:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A0806B05C3; Sat, 19 Dec 2026 13:29:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7DC4E6B05C4; Sat, 19 Dec 2026 13:29:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 58F706B05C2
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:29:09 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B761A1A0D88
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 18:29:08 +0000 (UTC)
X-FDA: 85561569576.15.17D21FD
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	by imf06.hostedemail.com (Postfix) with ESMTP id EF7EA180009
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 18:29:06 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=G+kSUTvF;
	spf=pass (imf06.hostedemail.com: domain of shalasheg@gmail.com designates 209.85.208.170 as permitted sender) smtp.mailfrom=shalasheg@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797704947;
	b=EHsiDJ125gJJCptr8BsJ+vigzqSMsjA7hZzZljHR3FntFcY57M8qV9MyLaJ0l5bL4nne1/
	Lgq9a67D5J35pDztJbRlgwQ2+22pIfaKKG70XTo3UCFe7duJbptLB73R5TNXKJE6OxEJhw
	QBim3WAE0syFBDhYACqw427YOzVugm4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797704947;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JNSHckLL6Es497HrrEj6l0rfIB0c2g2LNjq9v5EPMSI=;
	b=h8N8shfnRPCeY8JDFBfW8ODikcmpkyOqrIJLttWqqJhvHa+Itz7ewfAE2cd3DOIrv9p7xq
	PvH3xoD3Sablcvz4KB5QS5V6ZXsunjv6hyinBNB2w/Pyk7tLLk7x7mN39rnreefdQZi3Sj
	z2EPSdEiiWOJpR89iemr6O99sdO6/uE=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=G+kSUTvF;
	spf=pass (imf06.hostedemail.com: domain of shalasheg@gmail.com designates 209.85.208.170 as permitted sender) smtp.mailfrom=shalasheg@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b04277e6f6so28113421fa.2
        for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704945; x=1798309745; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JNSHckLL6Es497HrrEj6l0rfIB0c2g2LNjq9v5EPMSI=;
        b=G+kSUTvF90QrNh8lCUyp9EZdrk7QHLx4CDSblU/NGFSGRKNakGefq04+hmQCqQlpLq
         /yHr/IKI+2jzqtd+BsyX5ipX95jmblbz8/Fn973PXqD2+sM+xCJi+6rmTGoIuQrb1p3f
         mMzjC//DbobluRn/0WZYNWTnOg7jEvXvXbvI/ZlMBZUWqy1B8opdOpsajTAGPaz73xK6
         GlL9wiQbwi68gXqQW3Ln3uciqGTDnSf6hCU+8ydzq1n6/bjMa40UN0GF3PVm4OPhuEKI
         w8oyq+IWGXrSUmKiP5qWeg7vOeWVwUBigrE0Dmt/jdvcehWmb3pewKsIhtdK9IBlU9OJ
         iIXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704945; x=1798309745;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JNSHckLL6Es497HrrEj6l0rfIB0c2g2LNjq9v5EPMSI=;
        b=fCcGCwUA/L5IfYqEoaHf2UhwG1PK0TwLe8AYWtkA2FzZKCVaZDXyQdUidQ1lESD8MB
         Nr1wWU3v8S1T75m0gxCo76Ge4T5ZOBJz81LjlKn1SfflRT8vYTwZnnvTqDzTuir91qZN
         WtBqC85cGMRpxFrt8KMjBo6dhnGkmNB7P2xExuj0W7R/RfgOZeLYkdc3V6k204g0W8gs
         Vvn/nbt0/ThGCZjRrUdUljcvhJvaHcvHvEpeCTgYQV30F5U4Fi3u/vCF4lXxEPGWFnzC
         pVmZX2RELHjXu4bfAu7XIEG1diug+PBsdB8WKfqoIzJc0aXXwhqVScW9s2YvrBIr7MZN
         er6Q==
X-Gm-Message-State: AB4q+uH8T5QR5OEWc3ClMrHnBmyDbDG/wiB2wjNSHR425mXyezJh73gr
	tK9ko9+qrVP89D4sbsJk9WFKGBOEDtm8DcBImzbYvuOi4ObaRkVxNntl
X-Gm-Gg: AZFdTZfAhJtYcMf9wfLunKnI7erwMAOMI9p7FkoO/qfrH655Dp6FDEVmJL6jyzZYyoY
	/0dTVeL47k5lCt8cbDK2uzUCs39PuX7be4sKxDJsSF21biG697WEBQ29aV2IjaeGYzTMcSbRwoY
	DDk0bBjqGEnaAefY1VK39st3sKBzfxwRWf1Fq6HJQedroeKCovKEHZTE7O+gZj5XTMgzOdBB2Fn
	OYYXVjYnB24iQSZwnHcYXzXvNvTjh7ciTmuEmJli60ffBm0mfF0JxCjuPVaWekqr12HICAZ+Uad
	SYGX1VBLFg9tFYrrhvRSPKU0u+syuAUsnMEHCzyXsRqcY79no0rWlFItVzS8xe5hMCzBDupKrKi
	lRdamMGh5kDXpyvWCRe1kRvYcXouNAsgfs8UR8w8UO9cQHCa5MFE3bc3hcfZC+3QHycX7TQe7I3
	HdhpZUs8IAznYSu+FkLi9asWP0plrpNQB51Lq/OTh6ewnExaY6vLaXwA6caL50iA5Q+7qqz7vH/
	LuOOLM2ShRWN2376HAw4qqryX7P71PVxJReoBr8OCUpm9NLi1qF2dqZ5CKc8IrTZomewu+6q0lO
	lTx6s+MqCp541khK1o0DyeU/z2YxK49UkZEsRPi7HdmDY6ABpSA5mcMt2mIOJODRede+
X-Received: by 2002:a05:6512:1553:10b0:5c3:5fb0:8519 with SMTP id 2adb3069b0e04-5c580a33b54mr306282e87.27.1797704944898;
        Sat, 19 Dec 2026 10:29:04 -0800 (PST)
Received: from pc ([91.223.70.239])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c580b30884sm409727e87.58.2026.12.19.10.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:29:02 -0800 (PST)
From: Egor Shalashnov <shalasheg@gmail.com>
To: akpm@linux-foundation.org
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	Egor Shalashnov <shalasheg@gmail.com>
Subject: Re: [PATCH v2] percpu_ref: replace the global switch waitqueue with hashed waitqueues
Date: Sat, 19 Dec 2026 21:28:43 +0300
Message-ID: <20261219182843.1602018-1-shalasheg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209213008.695939-1-shalasheg@gmail.com>
References: <20261209213008.695939-1-shalasheg@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 1rus9ghpm6c5ekn7pq7e9pppmqe8axai
X-Rspam-User:
X-Rspamd-Queue-Id: EF7EA180009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797704946-444347
X-HE-Meta: U2FsdGVkX1/RdrEW0t4Q5/BxeuOx4hTG7oBUlJVfF7Jy6XPqNxkUXTa/ND9J4stBsJYcU/1bGwJjPyRxKQyHKQRgwRoH5M8f8gkuWpWwKBnO+4ZK36yESk2zuCUr6TCF7N4jM+KT8e8jWQMguN9LRoYs6UFAq8nYrDaa3K91uYxlmykuOm7lEKqPMmqa+88BeFJi83cMakX8P/PFKC2qbOANrUTIhSCR/wwL+Wt4/esB1UGtfoFN6OwATkkugKCtYe+unZ3+KsZqP4F9yIZxkHx6U+iDlYgLH/0Zd7cEADv2sjg/CoiVXCpswLMP8v2RGbN7SxCb4Bhn33DorIPtD+N7rivk4v2l2VBKHEfFg7PVPqJYluX05sVp2t0laL+y6Blm7bxbeYZySyJgtRs1FyL1kxCVfTiw2fJOa9HyK0IDxVuAB2euonF/0qXRT+mTLYyPngNEop+JG02WB8h8RxlBScx+R+NmKkZDLpgbJ8n7eWtyPbao10a88Hn/PsdkbEW9dTXyS9aGPHjqRSEQfl8BcyEY4E6aEuFzM6oGzF/C/vDJ0EN37gcQYfQIwAeQ1/xQugUsWhZaE0wbhqhoKxxCwNcuhjQUjqiZz1XjadvScU9htaU0mi8RDdGrGqI4nvzNvIxGN3Kyk4QeTcglNIuajYlrUInIPTooC+4iRPzbZCy1/UxdIjERUtvq+ZKtdvkxMD0CJ1IuN2V7PSFcL1xoFAkd4XHyi5LBt7YjK/5wxzjvmd30A/67Mc2cK4VutIQ6TKtZURFYJfqytCcLd/pr5jSR0zCyVB1M7ViVoKgFmC49x1Hl5mjMzV/IV2fX86Y2J3yan3WbM2qdQe5nJe4pDB2myYrMhw7J9U075SwWT/46Y9PE7qJtEVtgEbSYjs9HqvAabatFrmWtS8ds52dvRhgbD/kwqUM0N7bZ0mPREfesAT1h2HtQWWQoYq+gih1OpWLMn990Eu7WzwX
 Ox6Ow/JU
 fW6gd+CUKxwwgyNzhTYPP9yBQdOCaAp+F+Pljqqw60io/N1nywgEsbYkX/5/VqqZPzEwnPOIfQTOMh+MTlnX5N+2Xl5Pnf8pvO+j9lHsd3RcBFUNuuYEbAnXJ9zSpDcFg3rRyVRamZHxc6aqiLOGijAVsN7Yb+Gxtt2QN+Jn2NoBXMX7CHdzBUgEdp6EoY6BCjGIMUcsrKVN0UjasgolSIx4VRVNRj+dc/NXvzvXuww3vZH1AVKq6PiORAXoL28W9QHNj0qQtNmdOsLlwfpl5BBAxIOx98HJHMhlJggwEplcynU95vx4ERkSo1OOk4p7TupYLbwmDsj55LK5Y2iVYtz56xM8+T5wdxMd5418oxnXL4Zv5TFVyjwZIOyx5U3p1wvIA+F2EPB0RdlrIfYLM70ofxLBR2ZPCm8ZSxm21fJfn2pMrJqCw06dS5AOtEWcZahwCKjbsXkSTY72S58oxpyhlu/MFmrRRfbkT+PauErE3b/xtpvBH+dKkwxf598Fc2WgWpVFCr5ddkWXk0U59Tlufne/9Utt7+O7lnnAELPGYf2BuEKKIPapCa36IvCJgmDjpUfLRVRfrEYd7bBkAcmTuD7LLYuvektB13/8rliN02Ps2uY0RMqvTFx6Zp3HTrspPkpYeFfVapH9y0dhYaoY5iK+f5oZq9ZtpPLjJDzGhIzFkCHvsoZnopOjuErG8JiwzRu8kh5M7ip5mGcZsl2aSr5F5LYR94O15tEXd05EeVUNnAMdWOnq1Fg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

Just a gentle ping on v2. Please let me know if
there's anything else I should address.

Thanks,
Egor

