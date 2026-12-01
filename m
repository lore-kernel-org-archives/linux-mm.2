Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52037606A680
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8cWBCtO
Received: by kanga.kvack.org (Postfix)
	id 338006B0634; Tue,  1 Dec 2026 11:53:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E91A6B063E; Tue,  1 Dec 2026 11:53:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1FE9D6B063F; Tue,  1 Dec 2026 11:53:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F32356B0634
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:53:15 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8C87B40F4B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:53:15 +0000 (UTC)
X-FDA: 85496009550.06.359CE51
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	by imf28.hostedemail.com (Postfix) with ESMTP id CC431C0017
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:53:13 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=D8cWBCtO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.216.43 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796143993;
	b=lCZUDFC7YqFydIzXsdHBAMwFOrNcu6bHlo0xIOtyCussqCWxN9XDVhAmRAAqcYfrViBvO6
	6SMiOrRgrmAEfo2QlVOcpBlooh18usHozQdxCYts806EKIikT0Y0XjN1UEn0JLBzpw0UZ4
	SgWyH7q0J+IK0Zg1/mLAw97N20OQHJc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796143993;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=4zVik1EXdUffhBk/8s90OMcpewb7DR902TiUDGMXNHc=;
	b=gCodhltmGjdYwovAq9i2BoyJGdE2ZWPRmSDFQERORSIBrnVxwugCe5S803Y24mu5uXdnZz
	DvMM555QGc4U6AdLjThQKf7EhwkQ4Qbn4D1tZ81hZECimjl/yvwW2DBvVLrKNXMI4jFIJ2
	VT4xeGmRC4rC2JWA7B1dMZhZPbEaiqw=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=D8cWBCtO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.216.43 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so7681739a91.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143992; x=1796748792; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4zVik1EXdUffhBk/8s90OMcpewb7DR902TiUDGMXNHc=;
        b=D8cWBCtO/qJWwoFE3JETq5Lj0XpUOpU231ZpwJ/35UrHTNA8KcS7WnN5YamSCNZKNS
         yBHeqHKn7g8VznMwffW5C8e6ejTBaAoGIxCgMG0iO7+k3iJOSaVRtmaOjx6ODGVW7ly3
         IBC8WMsyAKtkTFPQesbrECw7ltF73n44WQrRVmchnUcHXgeLfZU+ZjOiIcgudRBO9lXN
         U29PbSbV0HsbeFfqTdX0PDYQ3BR9jC0S3rNgI63dIjesMBsS7vlRQZqYca25Um7f6PtT
         FSmQl++k4iHB5lIapflOYqEOfQQgTcLiQ0uqcEY1HAjFOwudwUWC2mI8Bymb5Y0UACet
         BFAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143992; x=1796748792;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4zVik1EXdUffhBk/8s90OMcpewb7DR902TiUDGMXNHc=;
        b=LwCgr94vwKn+o/xoBtNYLk3oewg+te8YR9zMthb1FCg5zwIeBLgBVeYeu5gM8duhbY
         XyybFzIY+fSwQzCyDm1qaUAsNRQuTnsbker7MFigJlralqfazJLbpxYTCs52peF0zAt5
         Nt5RJCIz7yDwxzKxiIcMi+qqQZroav6vxoewyb6EWD+4i3fNO26UF+bKc/EyKb0fjUH+
         +0m+BhXX1h0gSY1GzvghK5PuTpnhtOx2RjNB9+Jz27cNCyv87m9A+BLQlmqXfYRd0L3j
         yYvqNWoXPp+YfxgWPBmbQDc8tBQEWHyer6tSNgxYJ0XJJa/27r0fdjITGOfDH2PEB8Db
         Yg8w==
X-Forwarded-Encrypted: i=1; AL+hErF1EtO6iDoltS+jYFn10VV8MnXj8rZ5WNQBHSmWEQ0DSmINQFOpl+H2IvJOgrzH9GqAV3jzmouqNQ==@kvack.org
X-Gm-Message-State: APuU4Z+1NNuLsxxT43WWx4T0lGDcAGY/tLSl5heEU+52u1dAwicGBlX5
	0GGINZAfJtucPmCS0JRFjV7RwRERiCYf8qXZXvIoiuEBgoIpqa57xtg1
X-Gm-Gg: AZFdTZfShgnR+u+C4s0ATTc2QAZN3y5Nh7oJrw/dxCD8vPBMc9Yzp4CxOu3mS2HdPnq
	JNcHIRidR7OvGogaADbEplztiDQQxlSikk7fH4B6OAfW8EjzENyydByk7cxSnBQ93QUvR21gLLF
	7kXIeGI9p7MWta2HZaZkqZqd6JGMmGkgIVpkd/47X8X73gyVkkKQh0SNuJFPMcqzDZsp8Z5n2ep
	pjLnitIqI1G6JNK7L2ZoOJFwAY71uLS5v4FXgVsUVGqpKgDJTgOORESKUajHxZpdSu4NgGNnfXV
	RjRHMlt3n5jrDfXfDs8BDUloUJn7ysiQx41M4UwlqgQgAeYw4CTzLPK9hoHtyEvMnSN16FNKZCd
	/tfHLiwP47OQuDbEbmOH0+5VTYcg8OoC+CnWdrbxkflgnPHTvr/vBT/MmtgiD4LVyQyBvr/WQ3H
	Iy1gnK424FMwgfGJsv7Mroa+BdSGVE1zgySQtat34wQL1wbQhl2CZ7UILm3sc0uoLLqLCaWIEnS
	1PYl03qcHdrzh/RD3gPWai4T7qkvLQt//rdGNGXyQYZAjTYQJb141uHiE/5wqizPeAHY+RTG4Hc
	/WqC3WPkTFpQ4mIW7YcdEKlDNC/rGjugZfCXJMCG0tX8zS7UT5CV
X-Received: by 2002:a17:90a:e70c:b0:3ac:aa8d:19ee with SMTP id 98e67ed59e1d1-3b41cafd533mr37694142a91.38.1796143992427;
        Tue, 01 Dec 2026 08:53:12 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm59558436a91.13.2026.12.01.08.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:11 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Harry Yoo <harry@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	Danilo Krummrich <dakr@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Hao Li <hao.li@linux.dev>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH 0/3] mm/slub: two small cleanups and a small fix
Date: Wed,  2 Dec 2026 01:52:48 +0900
Message-ID: <20261201165256.1286791-1-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: CC431C0017
X-Stat-Signature: ucbfmf4u5t1jieg46119m4g1czfaog73
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796143993-519136
X-HE-Meta: U2FsdGVkX1/OvRQ0VjvmM9vlEvwCUO+xtVLxf8AAuXUKOhG6lxSL7TjVfSHm9uuIBn72PYsQWv5coy3NGuyO5AjD3t4h2u9MwtPDDtvsXexCvCLz8GSYVjpn0gQqaCiL2mu7yKpWJJoRKpMRi/c0qQk/m7IYsg/9LiIgiBEABnRtnr7xVx4FlY/aFCqUxjF4AMRwAL9UYufdCk6V/uFGOEn9F9c8WQb/2KfBVlLcbNxMhIUa1+M/AXkPxKSJptQkMhz4BIjNe0NP9fTgLB5eB5gCOH7vX6mNE57V90UOTlQdgvHsaNlGN5Ui7NCKRRZv86XcbZyrfbYB3kmnukst2stWGDF4waU126OoYw5/uGPQmc2J2Ils6rTcVbOZ/Le85EYnzZW08N/YcOpwhpJ4HJzSkv/yXK9WLDEYIV8diZeYH+3YfUoamh6xogrWo7Diqk7GNk4BJWER0+E7Qn5Jg8HBc+o685j/Y6uKLt8lwoP238fMdaTqB6Ra9ri/pXjUW10Cdvt9cVuqUzKWmAQDBf4Yst7nxgZNNM2Ss0LvpISThKXLwJE2lytGD577LgwT85mMyXjE7jnmgP7qmoKnHQtouY02g4+Fj20ydk7RwTzjcj5kKh9pFz9AAG2iQeMQO3ljUqWtMderViVXEDeZmnIVk3OR04K489yaDsn+s6vEky21jOCTnX6cx6xWcrMaHtvOPbi3e50ZneslwoBZttJ5aAlY29W8u/cynFko1bghFOgKf9vV8FMfx9EA974pAPWj7BitzMyy9LcJ4eqyDG/ArlBEHw1YyCGTzDRmECYtc+0T+Wrf1POLvWcV4UETCg50xsy79dk2vc12liX3Yhq0OOia8+nagXkiGwpkPraZRaglYvjOYFmSh8WhKiNjxpC84IK4UlOwVO8sb1tX7WlScseb1kM236GzcUQPiy5XVY5Xo4xt5Ti2NHz6hHn0LrpIY6bK0NDfzhDNZJP
 xNh0mgVe
 uBaftaQpZpgv5o1AJogLF3N4khRliCwTjVuX9Yn/DcLPx+QvHB0yHtFcC1hA8KtombNV054Nq7m1VS9qCK6QBowEJ58OWBG/qKCxMk6Y82o9UgV4SYg1hMOVhSDAQhQp5vvBNM4Ay8dbiNVb0vMZpBQWUTzyiLT28lE/sASWWOJMi1PD49T+bQ1FQ2CvBR9bD+dA9cZkknorE5dsQ4dGy4lhQRKA9LRevglDEy/8rQTz3N4cQG5wV6FYTuxMVw5JkOiBQETPJJs+0ffrg5R4XeVbr8pB18ZxiPvBx/3a/2V+tbXU2K3KphjmxxH+HybhLMsaqIGkzBAD9GtDjaOjdHuNWaC8vKUmLauAiHoiJVr3yGSA5IG6r0EBn60nIIpp7m4TbX1Llz2DwfMVQDKswltZVqUbRuBDJimnRPPn6iA+PRiXPhbiq7rb60FyWy4QcmoK8kYYn45DMpurM9EFNgYKEfkfSJ7Kkn5hFb2+RFYpB5h0xE9d6oezV66eWwRpSWfOf0aJtwSFNCCdVP67d3u9PaL0cEqoeglEnVcTrevrhE9nY1E0BO46Pv6eZcUyHbFtoSCQFCAESyDMCldSFGS9b4uSv9+GQOGEWcFAywxByOXMAp/a8AsX9RhBywiIcfQh5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

While reading the slab code, I found two small cleanups and a small fix.

Patch 1 removes the always-true check in calculate_sizes().

Patch 2 uses kmem_cache_alloc() in bootstrap() instead of
kmem_cache_zalloc().

Patch 3 copies only the requested size in kvrealloc() instead of
ksize(p) bytes.

These are *really* not urgent, so it is totally okay to respond after
the firefighting is over.

Sang-Heon Jeon (3):
  mm/slub: remove always-true check in calculate_sizes()
  mm/slub: use kmem_cache_alloc() in bootstrap()
  mm/slub: copy only the requested size in kvrealloc()

 mm/slub.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)


base-commit: 0b0985aeb9979c5fa5c3b872cecdf97ed4ed2b3e
-- 
2.53.0


