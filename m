Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D20FC606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GPhYZYPb
Received: by kanga.kvack.org (Postfix)
	id E7E1B6B05B2; Wed,  2 Dec 2026 21:58:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E556C6B05B4; Wed,  2 Dec 2026 21:58:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D6BAD6B05B5; Wed,  2 Dec 2026 21:58:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A4E686B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:58:31 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 19B588053E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:58:30 +0000 (UTC)
X-FDA: 85501163580.24.AC365D1
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	by imf03.hostedemail.com (Postfix) with ESMTP id 3C43220009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:58:28 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=GPhYZYPb;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf03.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796266708;
	b=DmgyIozRadqNDDnqsR0Yj5oBSKgDkNXTuDAbXyCL10q874M0aHRAaP1rLyvGUVL1YrGKH0
	rZ/MNAsBa3aKfrlqDvne65Yq+CMBTJDVCIa+UyzkFqB4JBjEyEI2JFBV8Kun0O7+j3XfHm
	aa/8Me1945DTZ200cSKy/A9hHwM/zh0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796266708;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=36zdfimpzss5eR53etbmZf36AoY9MlMAiMFaUwcAGGg=;
	b=uG8kFVWtEcl1QSA8LsX2T0GB111TANsljGRn+BDQpNbsmq1+vIDKb2zK72n857NpFOasMB
	uv4z6TQVwjWURM5xCcqciTZ3rc9AnVR72Vhso4QrWcRs0IQJQaisPl9pFUuQSwvR0ysQp5
	o8auBViKknT2j+hWM7p3ryLRD0Ec7rg=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=GPhYZYPb;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf03.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db0791748so15751337d50.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 18:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796266707; x=1796871507; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=36zdfimpzss5eR53etbmZf36AoY9MlMAiMFaUwcAGGg=;
        b=GPhYZYPb7Lj6tv3izD91wx3ANHPU0k7Dr12g1uSWLNwuYIzdpr3oO0tpAXo5QhRv41
         zyscX8tf/lT2RQBpulj3/KsDXQPUVfLHrErBiqGG7k5G6+qBD14ey6Qaggv+wjj7GEXc
         UG7SIydIQrGM2urVwV4seLpqwRcEDt6+lDnuc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796266707; x=1796871507;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=36zdfimpzss5eR53etbmZf36AoY9MlMAiMFaUwcAGGg=;
        b=VDIUi2ff7qKd+JsL+TDJx9iDTVlLRxsnBakqvNtPnaCdwdaKmVD7KEjoAiZT0I4xxR
         feMnrcpYmN/+ZOtqWuMlJy0VkkaiVbIFmQUa1pxTbhSY77WyDqOR9TFdz6h6DQk16eh2
         4fxoOlTUwwgtOEtRn0YnkdzAj62UzaaFjFc74BbyOePcmJSmV6ykbURZWSCXYBHk1sTr
         jJftdG2w5FUKslHY5ICQ58XVleB2tUHXD+YxbMg+yG2tzr0jR42OWKgVIlhcrX2U18w+
         N4spfA2oN0c3Tu1VP5LXfBB1ZDy5wYbsp85GrOA8lkV9GohljXxiqdBVqDOq615gBCTB
         n+sw==
X-Forwarded-Encrypted: i=1; AL+hErEbOLqyh7qb7rI7GwBXYiHycwfR5y+C4UC/6RWekIxIHenk7ZQUmeNNsVnxNN8b4qOKIe+TPbogKQ==@kvack.org
X-Gm-Message-State: APuU4Z8GiW0obs5uMW6Angl+97ZUXz/UGUizJxOjdJRcGhaSPPJ4Punb
	YCYgQkk/zrRlF+Ue+NtIi48fZ6Xun32sKHSXyLxslk+b3qvc5KicxXQaJ/mJnxuO2ss=
X-Gm-Gg: AZFdTZeW8PLtNVu03w1gEbYmXDMPPKCbG1SzQxqtmH8jCRl7S63lVps5050NysGnwrA
	anpzclVzszgc1JSzRyBwXmybjCUqB74WiIOeP4jtSxsLxZAzRwV2TZSnhRL/5JPiHC4JULaZMEo
	U+jbGb6tNtk0btl9Zv50kLrAzbUGOHUU20DSJ1VRUeMKUUXtvGZMjEWf4nWL2B8rx3+Kdxn90Cl
	A/fI6Da1p7w/RJUWnhE6YdFEjXzGKB8R9StGZvHYDJmL1JOffZoxNmQTxPbDYFXyKgicIEzp1gK
	rs7TbAlmO83XTEivZwXdXJzi49PFVDtKrcPXhIPzkpuBYd1sMEmAKvSaTuR0yNOWN14NgZLJMAi
	1i9mQsv1kWX2stszFYg1477psfCje2IOAolnwfOKx/upddxqPGwKNntEOUzoAwrfISl2/3aKYxe
	Znp/M531ZQ4nupE3PcWe4P2OL892/Y4ZEpROhs4DMhiGLWZcFn7JnaufzwjtjtO6pa470zjJYpv
	DhVwo2zXdgh5aeOLQYHWIAsYZ8Qqt12DyWL+bxYE9vaJFad3HeNbMSxAF8XODg7RRFRAL0n8N5s
	vQLkZRzkEgIOuL+tyqAvsyDLc3M6kj7eROSLn5gUaAnrNMADxnePlu8akjZyqagRvZB7Nvgg3XL
	8cQ5hpi6GhqtFJ7N2gjXEIOgEKpnHM76vUwGrqQv+0/K3Zdt63S5hVVNCHrrj5PhiITgg3zhXUw
	c/tn5RARjKe55bKQmAym07rLw3eAxsqGvUJrdON2h4hFj3x/vpmLgJNfBhu9FirR0bHnmDsuCIy
	h8wD1FvIgvjvm4/LnSQhZ9PG829mUmhIY0S9lHDPLqO
X-Received: by 2002:a05:690e:4012:b0:67c:1907:5933 with SMTP id 956f58d0204a3-67df444f760mr21435712d50.75.1796266707437;
        Wed, 02 Dec 2026 18:58:27 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm18920048d50.10.2026.12.02.18.58.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:58:26 -0800 (PST)
Date: Wed, 02 Dec 2026 18:58:23 -0800
From: Chris Down <chris@chrisdown.name>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, graf@amazon.com,
	kexec@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH v2 2/2] kho: drop the handover if preserved memory can't
	be reserved
In-Reply-To: <2vxzfqwgue7z.fsf@kernel.org>
References: <cover.1796126791.git.chris@chrisdown.name>
	<58bd4ca045b33b71cec8509e893f4ff81e372dc7.1796126791.git.chris@chrisdown.name>
	<2vxzfqwgue7z.fsf@kernel.org>
Message-ID: <axDazymM1A9r6xZ3@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 3C43220009
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: hu3z4e1owdo6kd7ce98s5jxx1e3rpnrr
X-Rspam-User:
X-HE-Tag: 1796266708-305023
X-HE-Meta: U2FsdGVkX18IcV2iWw/6JdYiqD73uYPmK0xHdFb0LiNqulBkvRznz5YHQNcMDu1mYh/OTjAHTkbsfwoMXmf6PUJmlql3m39M2nJ/qLIaR9pSpIdzV1XiwZKpGCOVoNg3X48jWo+ZBySwhcEQ9U5q5ba8RokIRrkgJdU9MzgxdajGykCoMLxi/wn7nu+SW75MOdhtVMpyHedsIZsY6hlvB6RQMWG0/Z2CBzBC2iMUkC09syeXYYdIN1yUzDYKmYaby68zmSnH00+pfEUsc3gQvaCnRDi9MXiBxKQC2oMOEiM2WO5B+V0uEY2VEJ/Vxl2CZnvpCcyjqQ6xdrGVsscinp5M56AYVsi5plaT2PfiNdAOGb1W9+4lniVJ+OYow7TsmU6fIIBIl6/O7y2UpfAh2y2prixKpZ5hVTX70HqITp8b07r2TusRld/olrnTc6OQjgOuJl3TFEA4rHdngsGImF+pgQSS5ysKYH89hFh2L6EZXEFIToM0TUTLyZKN/ehDG5ztF+BqDkKkNCwZEBR68w0lH74C+G/tVT5QMDU5ALVxCltn7s2ArZW/bY+9+yTUuk0VXdHqNu54GPwFgAqkgZpVCcEgRIfnJflXM65Pzsn9kTOfEg0eO8bj3A99DjpeJG0kza3oj83rGy5kNuZC9cNtK6v3t6NADwLiYVj2V2yCk/BnevVpoWiRtCXbGdCXkBEyMPeIOtFi5V2w8pkptKnOSkAoRyFrXNOaI3pX6OxjUkSnd109QnqblV3KP638xL5+POBO2f+BaaNK7Qk31fYZWXm0hCCmAakV35rH7wAUHTRL9AohczIZaIqOHa34763GQcfpHyutqQeE+l6z9sqJsc4mRGevJ6l2YnP7DraAnltKICzO3lbKCetz7j6fSZl5pNM2de1r7Ank5nKj9OUjBfVT8lgoWqMgppkySRY41w8iIEXzhO95v0q7BLW+au8xV7HVD3tu7LZouHq
 oldU3mmS
 gYzbRDsAez51rnv0LQmLoa0f4wHjJ3dCVSB0zgPC4rbfQzwpyt5Tdsn5zu1Yp//kghTyeRRYHzB6M6e2OprYUuI3a500UIm4eMGGvxMdDuPRBB8CNrCGWTvmofMafdfOgIHEQB1MoK++vIwQqYyKkNF2n/a8KlXlkJdo9QbNphxvEPrWQ7cAdI8u3qvzhzwsN/I6Vh1hr2/FUOX5uHRo2Xm9gWao0CJgpzU1fTenrzgitKqEHaUXIy6/DyRQfePSljsLQQ0WeR24FvEJh87TJxDy0E51zvS/y8z2zs+9gS//Q+aYVhHBXmepH+NfAoOVIOpwyWOQp0ns4zrECTqFLh9BBUGolG3+6dhc5GEjZC+wGalJtF+OeKNYTesCScF6qU1hA4HPNU4C20EWiOPDZTT2JWs+B26tTq0NbMjELAxjqD57rM/yb9PGmfKklVhhDR9yAA5mmvwvQf+javSF5CnmYnAsRcoTkRUQufR0ZjNsB8z9ZEkb1/sqrjOyFRwxJIagvjtKBZVSr9tosDv3aVcnthHni0nEx7NRxwQ99QuJlmzBoRW4s8vkmKMwhFOOVNS5TRkZdh/UtrcEhJ5pllLU6Vd8jV40S5rA/9aqtmDYKtEBNhsZwGU0yFUi3rKt4Xlul7yAhEfDahmY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pratyush,

Pratyush Yadav writes:
>Perhaps:
>
>    KHO reserves the preserved memory, but that happens later. Handover
>    failures can leave it unreserved.

That's clearer, I'll use it in v3. Thanks for the review!

Chris

