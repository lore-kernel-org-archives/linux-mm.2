Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF9AC606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 06:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9Q961M9
Received: by kanga.kvack.org (Postfix)
	id AB0926B05CA; Fri, 18 Dec 2026 01:41:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A41276B05CC; Fri, 18 Dec 2026 01:41:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 901FF6B05CF; Fri, 18 Dec 2026 01:41:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6C3D66B05CA
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:41:38 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AC05B1605B5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:41:37 +0000 (UTC)
X-FDA: 85556157834.02.A6F8A3C
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	by imf26.hostedemail.com (Postfix) with ESMTP id CF55714000C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:41:35 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=L9Q961M9;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797576095;
	b=zxJjg1NAAImeCyRtOAE/RA/oH356Q+Ft+k3U/X9xIEjDbVRgYsCXpniHb7soawIinTKL9Z
	NVW24qKrYmyeyzuCIcb+okndcgeT9A/N3XzwAxQ7XiFnQiC6Oyl0HYJZ0dhIZzvz3ARDdR
	/KjslClaF4LqCemehYMMW24hegc3eBY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797576095;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4mqf4IAP9H3o3iksBukLHCOaGJy5b3Q156xVUNseO+8=;
	b=psaNT6nUsHEHGvUi5HgpSp9vFVT8MBZd3FkToSXAAF/jtD+lUbK/H6EYELznz4YHAI0azX
	4L7GARtgn30JBjHbpRFAm84zPjbjxHgI4eZSNIRvFB5UBt4OApUMNM+0e0gchrTumRFNTC
	s8i+f1E+iZAYCIep6Bz13KEHDScpeH8=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=L9Q961M9;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b7aeda37d0so6468367b3.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576095; x=1798180895; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4mqf4IAP9H3o3iksBukLHCOaGJy5b3Q156xVUNseO+8=;
        b=L9Q961M9dM/JXfNclSX9fZgsMK8aGOVgKvNnKf8UXsqqSn2qlTz6qduksZ2izzCeNE
         nYHzlwZRNUPH+3dXY1pvd7QfAvm+Q69NxoqKGCZcfwAiDWV73JDjLwDuMpgGioHJxJmM
         /L6Lad6VBVrdQDXWvRuD+z51oAtqWzNtUfTsKQoL5bndIFXsm452uSZemBGmnEIOfZ6G
         mEVa3GGWHGPfQuqJCHo7zeUZ8UdnctTQZdIbWHbY9S0G4kGi4jY55gEOO9fORm5OU7LK
         SOncuUoKMHl6ZA94giJ1yHuVvp0kPXzEUPOb5vsC2uia+W11593TeddPFntQVtEYHQr+
         zE1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576095; x=1798180895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4mqf4IAP9H3o3iksBukLHCOaGJy5b3Q156xVUNseO+8=;
        b=gO1m1DpdMO5lvHH2n1qk+6BpVSWEzcAR2cHtF1gcMVmAYt+VEHhzbkZ6j3dGTLo+xc
         O1AwcUVorngcL9+XQ3qrbJw2TgKRSXpg2GRHffccMHNz/vC6JFQxkm4Zh6rmIltCN8iu
         5dUhlh3EQEBtZnhkJOfRBkfsPVft+EgJ8fkuFCQQrdzLdsx6+mLcB1l5YnrgnCNghwtO
         wgIPochhos3PyNUmbCfvaalKYmZMfbjwwItggq0Ob1+C4Hj8p+N174SDj9mJu5+sFndB
         Hj0NAIJ8e3RcwqkjmOzzkCK9aSdf9c7d5iPXE/wJQGx8CLdOuRT85b+xaGupzAS/LPO7
         ZxzQ==
X-Forwarded-Encrypted: i=1; AL+hErFHkR55gwP3mjmePMGfY8sQ/mDge8Q9LVPaYIsVotMSDbaiUJN2QiCjcUwtsQialHFuBHhfMarg1g==@kvack.org
X-Gm-Message-State: AB4q+uGdSlDKnfqb3tovaEWoe4f4HQDKitfC85bjtLpSCcoBPHQKvu62
	Nfse3b7lj9SyrSN89phHqKggmjb2ApvA22SlU1uOqA5JEEwPNB5yq5w=
X-Gm-Gg: AZFdTZfqOaNfw/j0H8bgFRvIHqavp/B2A7lQhiHV/RbbBm8aHtE5sZ6Rj3BRYM8rKzh
	lLn4WKVNH2PgBUsd/Y62fM08vAQiRX1By0jjalW0a0Q4cdswKGJFUX9r4feQc8nygqgtk7fv7zT
	H+qzvhiux6dwUAcLXPiWiPhOyfalcPayoibNAHQz9IAIGMSR/yYLyHrPMRRwZQz/LbX8j/mYOrD
	UFm7IJn2VbyERkT+NaUVRRWoxy1bZnnPHLrRI2nP+lawQ3PGIMSGiZ+3RNrWtLQHFk0OCfIguGq
	nlcA3XVhRSceRcLrPq16ASm6/qvdOtyPzlRrkBndqSw7aavN30u4Hph0C+kQURbJTzFAkfbpggw
	xLrNKZMDvDi0rEwLqTF0zVFuJ/dSqTuKGK2d/yo0eOTbhj9N95DZEa6qKMOhx0Tbsd4IDB72Fvt
	yBHSmBFlCtdLzQk0Ybx+5hwyH7HxZQ+koUtA7jwVacPGP2CuxF5I5LWLnRlSEsJ1xbjnT7YQiYA
	GhOuvzjZRDANX6CxD+G/xxMH6D81DIbobSenUFzYFbxwvO7T9DRo7G/Aza9eFYlBEXagqAlZ+EX
	juxohtkiNCKtALMMIzy54zfvElBOGKI9Y+BOrdE5xaABXj2BCN9uivC7iJ6Sr8FkIix9pVbdsFF
	AfMQPGa4c4SZxMwgAqBE=
X-Received: by 2002:a05:690c:c3a6:b0:8b0:f0cb:80d9 with SMTP id 00721157ae682-8b7d89dc641mr13264037b3.29.1797576094912;
        Thu, 17 Dec 2026 22:41:34 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7cc5acdf2sm28142697b3.32.2026.12.17.22.41.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:34 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	sj@kernel.org,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	kunwu.chan@gmail.com,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/damon/core: add damos_quota_goal tracepoint
Date: Thu, 17 Dec 2026 22:41:32 -0800
Message-ID: <20261218064132.52633-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217160343.4e3ffc35@gandalf.local.home>
References: <20261217205838.42752-1-ravis.opensrc@gmail.com> <20261217160343.4e3ffc35@gandalf.local.home>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: CF55714000C
X-Stat-Signature: oiog76d3o9p3cm7wcewaxcpi56wsxpu3
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797576095-318364
X-HE-Meta: U2FsdGVkX1+SWL7TzScO3Ly7XH4PE/XbSRSE9FFFz8MNDIv7xHoNr+kkzRh59MCKFxdtPBCfdIs73p7c4HpZEaeukHjO9uFtUEF2icriSsNoLzaV8RBYCZLwhaZZS9oKtiged/u8mDOPEySWrJGdmY6ADTSvFZPIAQlEhOxKQUzyxA4LQEIX/C3CWxUDw6/xOzzS9oYo8jBMmdMz3XPHc8mySpz6sQIHYaECgaISpCr3mXWaeDIvv9o+DoMkUGhdkuAuNJEi0vYzPQs8FdYsWYHZz+TTh2cgRgl4cDOmXAab7h3uO+FDytAwub+1aHki7S7i+f6vFKAhtZQOJC/9SYyYjpqgPLSJNGuIfk4pu45GVeFIB3uB7CVaL0k1wEPLnSbRryMxk48tDho0pGG0W275W+z9NeegOWmIx9a2rnJNbYKhdSoREvTvpoR2TknnojClYTH+NczNpeAvJm+GOA80KC4M/BJlTe7HuhAvuDq8+k71HMqqu9KW6sJxjFCoBc6MnNS/H1QX33qvF0Pv9iUgok/qojeDJ4YIRVwsUHEHzwWjN45D7Q80qngFrMVSOEsNi2fOLxKRKsglXCvYQpaxkKn5gT9ey7l5IRimfaLl92RIOFJVH/VagsPiUUW6cgq5qyltsJHRBH1abD1GDBqO2C3Z7HcgM7g9iyf+EiF2ZGjX2bVcbp6XD0S2JDtjQ4gaVyx1K48OT42M/Cgj0Ju+MUlBCpMbj0vG89nzKKNke+fh3aqMqksONinfqomr4ftJtTzicSOtoJ/A9kdVa835b6nQn/YWWMoJWLX0ENjD7dkx/XRlqToV8dz0W+D99siX3ciFtzVZwxfzW9FfiqPKMlKgdET+ZVXy+m5TrR+odRBOs6XF8CP90rf4LE+zq4LSpRGqYmo20oN+bcdKfB5zVKDZdbGkKv4rB2du//aW+E+WEwS8pLMkj7fSP3CIMRv9PpfxqrtvF7PAG6Z
 yjGrGqCV
 44Xk0lnK13plaPgPXJCTtDoDUcymR20U5gQj90HKNdm8X1irp5KXmlg4rw9ZqVOx4CRvKAyl+J+IVZ9ybbpxfbTPM9RsNmm208dhRxBReVlt/HXSZdeL/Z20aba2UB5cWPCwPSAgAVqG0IDMR8b9vJ7W3fmiD7RYv1Lm7zxdPcfn9IwilHdu1nuaM7ie4DIh/knUqeOnPYkGNOQBDizwxlU7LakvCjj2A2KWwL4vri6VI9f1R14VfTmYcvzbevLviW+Wgg5lb8D74pJC2dHJy1UG9PsO2cif7yek/opFgMboG/QCWgslU+B/ttCex/LiNSr9uTayDwgW/BG+8a8fCHHKUj+04HTKB8iZh0rJ32oxDbVwy0Vj4AQOsIj9Y7FIPv55tJXZMXrZh5PBU2fFaDtY1OwhoxHK77539m1EB6Cvcx5H6F3NOjekjv7mTNkzymrqB+TmwUMbwUNLqUNny9OeS061Yk1rW55S+94s9VDEnBsugrK6ZyM2VocPA57KMHelikwBH8m4VJzukuNegwhKZhcKbr/OYZIc7UkZf0kzbtzcbFYji4QB4V1oHnmcCexVIdopOPn01fmvUac5MkbwuqJemQoImso2MLrtmDOP1A8gsUSxNrykpBubDpvcBC2pmB527NeGGC4wziZXJCLzypcTaYlsaI4SJFC5FiCmwBUrZpZgdvr6TqxNWQhWI5QJy/C0C5XqxuAnNQB9mO5duuS4K2L+dcgERaPrmFh34gUOltwo922zAHPHaMUVR7XagRTw9NKzsbQgAcq/ZE3uOaLya6JmJ4jTfShzIYl0wpeE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I will use trace_call__damos_quota_goal() in v3 to avoid the second
static_branch, and also format metric symbolically with
TRACE_DEFINE_ENUM() and __print_symbolic() as suggested by sashiko.

Thanks,
Ravi

