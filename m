Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D280D606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 17:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzEgRzau
Received: by kanga.kvack.org (Postfix)
	id BEA9E6B05B2; Mon, 14 Dec 2026 12:40:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B99C06B05B3; Mon, 14 Dec 2026 12:40:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A62556B05B5; Mon, 14 Dec 2026 12:40:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3F8356B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:40:21 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B15138035E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:40:20 +0000 (UTC)
X-FDA: 85543302600.14.0E1F48A
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	by imf25.hostedemail.com (Postfix) with ESMTP id 01250A0011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:40:18 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LzEgRzau;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797270019;
	b=GN5Kmhie4jCZHrocrvgbAICSSwVfdBwOOltcZ8Fh4oFdMek+7+NH1/5/NK1Gx5agHUuwiD
	3QYWNPwKyL0LeRRbZSbDVrcMnXwLDo0q/KnwDlvMOWZhO6Cps81/YznXpMsxC7dJWbPff9
	25xYgN41AjW2HNqVIuKZgeG/zzcnk+0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797270019;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=LDyknIIPzGmASHhaWPNVq56/G2oLFk2h6jgOKaF+m2w=;
	b=0WuisPF0RVrTdGDP/Dq/+/H/AXiS+F8ppkdWw1t/BvlMktYfI5oT+yWimTph9q/FfOJU6b
	WcZItTwyubQitKMCmABaeAJ2a+e+abQwiT3jgtL10hTzjn3dBbQRHgSm5Zu6zOe1rExS1m
	l7KMJTL1uFlZA+MDbWpjDFFAzWWglwI=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LzEgRzau;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso6839209eec.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270017; x=1797874817; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LDyknIIPzGmASHhaWPNVq56/G2oLFk2h6jgOKaF+m2w=;
        b=LzEgRzauoArVq8t7UP9ZrDRhhpvPkayODH2hP1oTFSltyg8k6LS/n/6q9AofhNqame
         1+55HZGGKKm6L0GXwVdeMSNAXTtB+lxrwUK3K4winF8YTQQovhHHNe4jQoafnG1QQXES
         R9SZ2bJx+NNwgt2k9uY6oeu1IgTFkpKVBRKs1aykCxSNHB3S4AUSsnsOw/J6Zxe36W9Q
         kO8BSJwyMYsbXPVxwm/xPv820AGPy/Ph+pNEd907GX/bMJ+Sb2vdsuSpm5mWBN0wJgDz
         2Jy2iDIDRPoxTzZkH7cBeRpYI1IGn6sfhoUFIyQe4LeTleRT8zrNZ8mmxpmBsGz2pRNV
         QKnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270017; x=1797874817;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDyknIIPzGmASHhaWPNVq56/G2oLFk2h6jgOKaF+m2w=;
        b=T81bFP5q8qB2BUfCCfnLo9deR7v8KAVBPlgICTeWffbRlyvxh2ICbPYzSOkY3DCHmE
         QSghQbce0mp7FrcfYqRDD+XjHGyOfHvYea1JZThRGhS+ciU3jl7QyG7IKV7yhq5mpH5p
         8l8A1zZTYVSeGpdKmQoKha/nK+wQI6Lf8o+Ejz22jbO05kqS6PIwZAfDX8njdEO/jNZX
         yaCTsQkCQRMFnCDMLFqI3TXdM4lJG0fQAwWvm5OgtdIVE52c5RNEF1yA1rTliAVclv+T
         5xtLZIls0rHN13xoEs2JdbRlqr6Yfqa5dWoaBsXl5jZMLSBiH4YKec75w/ka5+jLRX0C
         D2rw==
X-Forwarded-Encrypted: i=1; AL+hErGpsckUsT6k6MrGl4uWmXjmpDnQAWu/jginRIDAzbMUnfbLEQJPdQHdzbyyIasoJa3AQNb8C5drYg==@kvack.org
X-Gm-Message-State: AB4q+uG5p4sLSAdK1IVloYYYsGGruqqIeYqS+t9CE99plZi6UZ+hogzk
	hoYDZtt0BPuw4T5it3XetPkwJJcaiiBg0bunep75lL4+SkChvVzcS2x/
X-Gm-Gg: AZFdTZehLjwmqj1piyZxTMhVjjAPvbGh2pWKtzCYZ+YCWRc8hOgkyflhSt98P+TQF/D
	ZJ4Vily+H5Q4LI8vu9Sux4Pt/3nD8hDUcG1SDBiwl5fKXNsk+VwdP6x5UInWqe58MtXpUbFZaeG
	p6+gCy3FXbiTY1gFiI/o/dAXSmzLlYWhGObojY3X5aROrnJ17crG1z8lbiGoMo5TxjtGK5QbQZw
	W0gWcXZjU/X4QbzlwY0l12GtS8AQvTmQ5KzZRxnmJCHTlV6V0xmo9GAkID/p+ZHmB4Ljd+2m7FS
	txHKJeFboInG1VaRIHEjQKEglFdDjWVk0jIDKxru9LCqlZcPn/A/c/81Gb45xnqvwUYsJpJ1/J+
	Ijtq1I46UDa2JMzv1dsvGmWp7vBZem9EODRt4RZu90mhEyVWBoBRdhRRhBNWgmtV3/mPr6QHdSY
	rY+f1pjsCCowgcKVIs97WpJwtAKhMZIxCK4jTZrfNj3EbKvdAigZ0DbU40l3LzD4QGUjKi7jEnz
	V1dUc2UgIVeYuOMfE6gScozQlLOXi/v/YNLPP5AEFmHM607XrtaEDwgIA2d1elmOzvLoqTnzyyz
	tJ/mr8KPxBVdo+jDszd8iIKNtlSpO97WcdP60PV56J3IIXAodXELvecUbqoBaWmmhEYcdRWLZck
	WWSBu3USQsTfHCycOAm/+nsbZw1hVCMJU2A==
X-Received: by 2002:a05:7300:3b28:b0:386:9ba8:2864 with SMTP id 5a478bee46e88-389f5fd6772mr9642163eec.0.1797270017329;
        Mon, 14 Dec 2026 09:40:17 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm26716819eec.20.2026.12.14.09.40.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:40:16 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Frank van der Linden <fvdl@google.com>,
	Jiri Bohac <jbohac@suse.cz>,
	kexec@lists.infradead.org,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [PATCH 0/2] mm/cma, crash: fix wrong reserved CMA size in log messages
Date: Tue, 15 Dec 2026 02:39:00 +0900
Message-ID: <20261214174009.95841-1-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Stat-Signature: 5pjenwiu9oqr1yd97scc9jorw3shf41x
X-Rspamd-Queue-Id: 01250A0011
X-HE-Tag: 1797270018-11232
X-HE-Meta: U2FsdGVkX19MQntYbK79xaLPnNgx515zsDzRSpZt3OJv/Mifu1M7JwxJTGfrctIEG2eE6fXNCmBo3ZuO2FlsfW73Fp4UVGYAQBu87ErhtmkGF//IPt1yerhsryKYAmAgk1ni7VnCPWNmwIKh5+flFpKCVCWIBEZ6G5/+TW3HR0kYEmXu1pxmJU9tBlqkEFiyma+YSYYi+2FPywy1NDjx9/OD2hKjrsPuqfWd1tnZ0PMbITe5HhF9DIy3CkSNfNovCn/3NuZXJXdUXBbPCUUQ/FM+es6L7AZ9TzkMcGN3oyYd0wnIlGvE58QgHVZ3sflWYJeO1/bBG4BBTJu0HIwrrK3Jc13Qj6uJmPpebE0EPz8AZIhDnDri53M8TxCXxZzgovHOKy1DhZo+6pZljrplUyjgVq9s++I8b3ovb4Lb+w+guVuiTEPcwyh5gJefMs5G40ImcdgewmnnmDJkqnE0JC9aEORAhkeHdl7SZZt53WQzT/BwgGAlrORKMhwAfGbUpP5c77y9NwDHeHfETK2CqtwDT7g33mKYtYelxrrJDGwV6nZr/Ho39/SY09bdKkxHZkFFPO+Yyg9uC0wZ9hsjxtaTZ00hAkJygSCc0W5go1FHlcdKD2fA7+BbcHT3Lu1xpPT28yfJmjsG9ASkaHo7kIW5ET8c+4rppkZRyTQNlsv9ke2W/up+KObSShrStGix+Vvuwgpho3D3dzXdD8BXGnoxlNAx6EECv2DNCybFV1cf7xfS4vNrTYCnZkpDbqUi17D9qyOTu+QqjzSaPXTJ0eusBunRNptpycl6jfEAKi5QFDFru+nZsZWjEmvTQU7w3oV7KzBxARPt3VL6k4FB63yG8lcDuUkWLEpulYjrKwSjvWfnWDz89QPM3gkV/5m8IDcN+AqyqyFb19v+rIVFesxs4gy8W6n7EDn195h3nj/KLUKjERWRqLQti9pyCENjO+3W/4V4ZVkg0itxHQF
 aYuERK6I
 WMo2L91POBdLGWnspV/o6cPZrx9uLcx3fXLMoNirzWhOfj1RyffJakgzI4271ngDifdUY2xCHFcguv8V1Rlmnbv7DpCi+vZ5S2PfAM3ie0vzNlU/gKoIc47mILiY0KH01ioUvGI75WVeI7CnoxGeHVNJ+5LCt+59OzvAy8OoWX5AFN7nDwfHqYo6VuGYLLWdf7DFlvbzKXVZDuexbsfeUAek4haSKXIeg+6Ktj/8hKmJPfTmA7J1WrjgzWw91cgwvLNJ05tOtH+qn2Sk2tfW06pHvN67GdbbSm4NZv4wv2oo9UuM7UsiWFAhu9wyAjW7XR2hlY/sFIMiRgpH5EI3VI5OEFb5yH41ZN6ggQrk1Fs/7bz1mz8hdKS3AOd70psAiTRIksjSzFlZ2VzVjy5CaWNn3yYhfM9loIAIgLMvjQ2uW9nckzv8OCs5v+eOjCBBHhgxLZ+6jPNazWIi89RhcegEiG1Qhxli6BJMzbeu76uXqTvBzL2cvfKhQ/RSFp9Je6+QlRnhyR2opTKqXhnH9MnQb/EMwrXXCw5UEbEfefmunbeUgmXS1ru0XYFdHLGu1M6w92Lxv7FJ3a0rBQn+rYIzGOCJB1avPFALCnJsXIvtzYvK2kfUNSSh7KU8LXH1CV2vq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

cma_declare_contiguous_nid() and reserve_crashkernel_cma() print the
requested size, but the reserved area is rounded up to
CMA_MIN_ALIGNMENT_BYTES. This series makes them print the size of the
reserved area instead.

Patch 1 fixes the message in cma_declare_contiguous_nid().

Patch 2 fixes the message in reserve_crashkernel_cma().

Sang-Heon Jeon (2):
  mm/cma: fix wrong reserved CMA size in log message
  crash: fix wrong reserved CMA size in log message

 kernel/crash_reserve.c | 2 +-
 mm/cma.c               | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)


base-commit: d0d65ff2e433e741c23715e8359c4a248d432179
-- 
2.53.0


