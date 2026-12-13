Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06A48606A32D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 15:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbwC2FWp
Received: by kanga.kvack.org (Postfix)
	id 231716B05B5; Sun, 13 Dec 2026 10:07:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E3076B05B6; Sun, 13 Dec 2026 10:07:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D25D6B05B8; Sun, 13 Dec 2026 10:07:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E0AB76B05B5
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:07:31 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7DCA91C48F3
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:07:30 +0000 (UTC)
X-FDA: 85539288660.21.7B02662
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	by imf13.hostedemail.com (Postfix) with ESMTP id 9DF152000E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:07:28 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cbwC2FWp;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797174448;
	b=4xpNynhKtYgSxLxpxUyrtu6FhGr3RHeiqt1Rvpdldc+1kTPc/c3hJIyFAezf0VKfuupPp8
	5+H6artmwPMtRL5K3HMU+dxDKhk9m7+EHCNTHouYJCu94BMNV4bs1hoXRA3JSl4UBpTzA2
	qgjDhB9qDU2wT5cU4NCFSy3tKEMLsbI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797174448;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=kA2tFjpuz5beMmgrG+gp16+Kai7QYFy/AfiXebNauE0=;
	b=C1k/eAdmmWA+Dp2zuXafLNUT/dS96yhXtB32gCMYSWJFp6/2h3d5tuSzEl0MZ2y/Ux1Tzf
	3LPn7shPU7eZMNWqah77BoOvs4/rctVs3Sn8+7/jD+GyiWOsqAqWeLbAI/XwMuoIjYcB7G
	Qtm+d/kY9L1xGAK4NoXrZgFMRwmDegM=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cbwC2FWp;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3869f03af6aso2776816eec.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 07:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174447; x=1797779247; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kA2tFjpuz5beMmgrG+gp16+Kai7QYFy/AfiXebNauE0=;
        b=cbwC2FWpUJedvFnFzjThV8fdSg3xUYwKSJbuBIHanYjdLWGtN9RrEFkONSHtFL+UZo
         uXRM2DPhgltdASDsEvgRb/SrZx3BqpFRHAg1mJPrmJwlnQpX8KITOWYijCAGXdz7nvr2
         UIP582nKAwZ+WbNwyrJfNFGhsw/0cP/hdaSKMwd5x+gOnKnoDyU4BxvI41Kg7KiBQ6ja
         A07H98U4AfLr3p9SIjCab3WaT3PkzIoOfSlx/+Oblxjs5CV4uzBw4TBBIvLBWvgg+vOn
         OoIwl/3D/7GnK1zhbWmDNvUMlDshvXWJoFCR1RLvIOwAs3aLoUrs8hKoH6M4RFV9PDF9
         5s+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174447; x=1797779247;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kA2tFjpuz5beMmgrG+gp16+Kai7QYFy/AfiXebNauE0=;
        b=LlL6TJTw1rrkTW1DkLMWz7aaTo2IyFrjdqQjyfIesC2zz274LqjlTOASkeX8ApSSZC
         uen1kaJtGczkWDsG7OZNNl9bzj1EYR71WLZ0B7a3dtCXrN8blYYPgISC01AGz/7r+OXO
         rJJR0V9s3miLnNjrGmcirn/l7ZdAeDSYFplXH8KXSH+iNb33shkAp3K+O4cjzwvAXaxK
         kryKqnSRzz+JX/eYpIfeohfs3FkdWd4AyDiZvA2+DHBjDyqWPGjrX4uSMDH0Cz5HjqoG
         x0lK/5FFzGkHtTxAVIFNoh8t4uIXWJcygg/2ttyHrMI0bDKdFhbwbpuBpVDR24rDX8KP
         y7jA==
X-Forwarded-Encrypted: i=1; AL+hErHF3m4aQc2kkE6MafuwO59oLipN8PgNW0kqcTXrmOnTngA5qJ/mk0ahdAnLPTpVa07F4m0T1LfilQ==@kvack.org
X-Gm-Message-State: AB4q+uGVvkuxIvvSWIGtY80w18su8EBjz1GVouoSxIk3gIWlF3Jta8iy
	3kLjtr/id6VubyWo2vWOP0w621+no3qpVIlbCKuHA4BndV9k/GPdsHFe
X-Gm-Gg: AZFdTZdTFLJ7D/n2dD08J2DT1r0TqaJb6NPKYXcsFeEOlEv83eEoh34j8ajnGl+V/Ub
	mSqprsWDmij790ucFUk53HjnIAkgfu064Apo4MyNTnhOC2elQWmy26lk9t94NgP7IohCO3Cf+L4
	ndxKq4lC7U41NqJBi++ZfAVkVOhMvQR+QHo+TU+HrJvtVXyjAUJjSUweCaO9bct0fCyKDAOdhP+
	WNYy641en793/SX5ODEX4CPVhA2Rtq53N0d1NJi+5ALufOD3bIoJTWuxD3sV5M7pZUjzjXZ6TjI
	R/ERjzcoWdq8kAut8JgqHySzy/VL9RMBgzTXkKa60ZtXQA7P1AniqkiaXsFby2n3v/AzsKVErwt
	Tt+qtNVyE4aF3vWYCvwNG6NOXmTKAKlHwW0cepBXMhFFhmriCeIJMWhk2cnRGmeRQa6I+bSasfT
	03i+oZDwovMGqXS71ZYoA49bVUIjJDiFq1wynowU1N5QxT6V+C28hgThz1pLdqIZFa97fThBlw1
	9JrBPVXWWVRuvUAmrGNj0lfGcUJTMhZZom7bTXmLS7DNexPlpEPy/7T41sIWsXfUfr05R2par0a
	9AjfbuEzwxY1M7TpDJbDV5ashiVpIbqhnshIr5pB5Pyc+qMxhziD4k8=
X-Received: by 2002:a05:7300:1486:b0:381:761b:f335 with SMTP id 5a478bee46e88-389f4c1b4bamr6581295eec.6.1797174447055;
        Sun, 13 Dec 2026 07:07:27 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:26 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-mm@kvack.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [PATCH 0/3] dax/bus: fix error handling in __devm_create_dev_dax()
Date: Sun, 13 Dec 2026 20:37:14 +0530
Message-Id: <cover.1797170921.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 9DF152000E
X-Stat-Signature: 1uxczsy1uk778nrnibh4hqwykdt9sqk1
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797174448-896509
X-HE-Meta: U2FsdGVkX19QT66tgr7Vmj1WhGmY7xnlQeoc36C0CuKoBAZ3Dar6gQCzHW6GmWXbcs0Ef93bmQI2iiZBmA9NiXfJz1ya8O32VgTmlehUO0y25qZz7uECaZt8l0e7WqTURF+LSC0JH9tHy+wLG31FRH1hzFfoj0rlgyMyLX+6ap54iPCm55McJSAVtq7cPamU0iGGXE4Z8wpGtFgdXnWRlosahV4IjFKUPY77NnVx0fd3YoELmr+txhTNe7kSNE0vGsnCDuONJx3cnVUhFoOJsz69h2mMjWL5HtqLcBughHqUXbwhfwvs+bDR0f1Ncl+TboPAIlobIkknYcWJ1PXY/F/SqtMkv21QOjqWE527BZAccNA0vAKFcJGeIyFLSvWNpwKTwrFgDGzNXtGHYyGbZAbapRaNG3QesocM6VUWBOSSptIlD9SWvuZKyfI/5ROM8WO8MlXMi874hyM1Pm02H744Fs7ZJ6FLqcpn69YI+cObBzX4Ixkfe7S/wxbC25u/z1DgYXYzWixPCqbOSVBs4J2HJOdeduU4BPjnYjyu2y+99v2JgXS9/00DLCZzcEC8bY9VTApmjG9oog37RBilm3SRTrQCwteMwQNUVF61Ooys82ALkNwIYAVy4fuvGU9hfPSwUyG2pWOBVjV2G7vgzNevnpMwDLDfnZumi41Kk+KvMi0KEOUHv7BH2j6MUMKGNgS29xz1OSSyHeIyHXPHvx0GAFnbiB4BVPpBSwt+8+LNO3AJCryrmtUrWpZ3wQmNCG02plIDcTNUA5LQZMd9N5k7k75ratgCvAs73PSprR7YwI6zbd/4U1OgluD8pasPdhNMvZcdNcX4PCbfcj6B9Bzhl34jirjpp+X9iaaUVQgr6MloXzDfHQnpHJZ3No6uB3781s9+8pktvwUKKpwI7ypjqC7GFhYhN6qcSCJQdl16iwuuKpEP9SFmHlJ1V/MIQFwqOoNG5dqn4sbmtXl
 OPZbuARn
 828FaYFn3XMtbRGvOvksM/x/0lYOpziPJt/kuHp2cVmpettbBLSXeSDZNHggsa8CbwSfGjxUpuIYCIfempfQYOaGf92hhUGawz7yJcWVskWhIN9kMx/c4wXS6Q8jSGOJarQWVixWOgmhyvFhwCBDqQV5CWZrhIrvLn8BDrbuV2pctmbfl1dI69F5AIuj1b1nKqxcZY46NkG2AklJIBlbL/Wg7VKU3u4OEQp66u3WtJXHTVd7QGv5frChX6E6LH/fsv+DjG4rocnp7/LkD7/yoismGnJW8Yj8ug5fmfKJvJWcaP+9yWjTKA51siGCsoDjdVIXSYqTEzUEVrFpWyPDJy9uPhnF3PqnOAno7TnniRjy6sfu8ePnLHTc5+sLi4oSqNXTFuf2PagCHJIH8hW3XoPdXd1sHcMBzk8Hpfzy57903AnI+EGsckb/ASYHV1Cgi6f1SIJGSCuu9OpTm4vigTuZeJpcYOr/JnyOxwlZ5Q+XxkVZ+lAGZL/5kQpYQyfHiQZlnmhm1/o0qxF4Wj9U/eisfLVtSHRbpoLRJFTfopmQE7i5MooRMB5ZXkKGfoO5k/QR0Tcr8ziCfxWn0yrlwSc6UMj+9Gplyhlq9i+0KNGbCbs4/K7/DK4FESdOkOhZQvmMSWGpU5BvyTaMHD7VYsLTsdEJfc2+aliZdVURYT+YWfrFwebmFSrY3DCKixudq6HpaHLmzdojpvxMd5GV2H829G8hqd4K+7KQzGIHmnUvhClLSZPLdFIaa7LGW5foM5JrJXYQwM4re1n+1HnnUN82pPA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While testing DAX paths on powerpc as part of HVO generalization series [1], we
came across these issues in the error handling path of __devm_create_dev_dax().
These fixes addresses memory leaks in it's error handling path (which are
unrelated to that other HVO series).

[1]: https://lore.kernel.org/linuxppc-dev/qzfluc4f.ritesh.list@gmail.com/

Ritesh Harjani (IBM) (3):
  dax/bus: Fix dev_dax range leak when device_add fails
  dax/bus: fix device name leak in __devm_create_dev_dax() error paths
  dax/bus: fix self-deadlock when devm_add_action_or_reset() fails

 drivers/dax/bus.c | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

--
2.39.5


