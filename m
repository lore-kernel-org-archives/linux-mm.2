Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70B58606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7j4saV1
Received: by kanga.kvack.org (Postfix)
	id 8EAE86B05E3; Fri,  4 Dec 2026 22:28:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 89B8A6B05E4; Fri,  4 Dec 2026 22:28:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 78A076B05E5; Fri,  4 Dec 2026 22:28:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1BAE86B05E3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:28:41 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 19F7EA02BB
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:28:41 +0000 (UTC)
X-FDA: 85508497242.13.813D4A9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 8245640007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:28:39 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W7j4saV1;
	spf=pass (imf07.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441319;
	b=4lbKaoW2sfscz6uz9DKeAndRbLdJfWpQ/VNlQEK6GTngnPVnVmbta5O7vgrM43Ry/EhTMr
	Q5Lfr0NWJP9bT3udYbikdmYJrIM0Or8CbV/ktqCTJ2roIQxBkyOGdj2QHgHCWRZ6hbI6eX
	A19w6aJFyU1W5Nq5KQNjliXGHHYz1I4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441319;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qfSRkkyjnk2ycCjcav6TQIvo0AFJ/vgddQa81NRPMzI=;
	b=GKTr0LxM2HhErbHDNpL9fCEKYwz0DcTZCTnpWusryyRVypGIKOqs+Vm2NUCVhejn96HCy2
	QUt7w5nmVGSvnTxgyUn9Av/k6qvaABDdJyMwdCMCcJy7uuiClQSv6WN7Ah1ctIK7YffUfz
	niRh4/VgHCAXpZgE2fLn3KLTKCRp0gg=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W7j4saV1;
	spf=pass (imf07.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 17CB46191E;
	Sat,  5 Dec 2026 03:28:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 14A0F1F00A1C;
	Sat,  5 Dec 2026 03:28:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441318;
	bh=qfSRkkyjnk2ycCjcav6TQIvo0AFJ/vgddQa81NRPMzI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W7j4saV1+Te6sTIVQFQgb62YXGnvkKNhhUnRSeIP4Y6DwdcoPrRZsDI/qNZ2+ciMK
	 PvSYRKvVjzt9DxZ9Eqs7Y21wnBDCuVN+TNmj2fJ8viDQtvbkcLJDpEP0zBgK8X6FT/
	 bjP435dkuLRb30w67CEQ7YMqUwqhlyYnQUwDmS5GwT+jPTeDppJdTHIxMIqRGpJF3T
	 vTLTjK/esaO7ECznal4oZaXgrRWp/tf8JzK7UB41sqdm8EFMS5EXkL6fcnqSOx7wg0
	 xr0YeKqKqqt6naN8zW+uN9aU5f7XrPNWO159Sc3Z5Ltdy4e8tsJya6Tcb2TYiw484p
	 uh4j4R6GPp97A==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v10 28/28] MAINTAINERS: Add entry for RUNFD
Date: Sat,  5 Dec 2026 05:26:33 +0200
Message-ID: <20261205032633.1702772-29-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9td3pe9ex373y1di3zaydhu6cwbu7bjt
X-Rspam-User:
X-Rspamd-Queue-Id: 8245640007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796441319-60974
X-HE-Meta: U2FsdGVkX1+Hvnedv/5zSHnan6/EqXeJXWhGwCtF0rOxHfXGKmqr4FInPoEmT3pqTk6VP7Z4ziuTRoB1+I7RAtOY5wI0kZlWbKYpENQ59vRdCMqe+cBJDW+PtQQFTjJs5R79uKRAQhkNfKsxbGgRDTPu1PQDXASAqMhGMpPQG5MPxcsJ6NmUdNVNaCcoa9ZnQynJdR0Z42RiQlZZ1J6HOPaA3/91xG+SAnj9zuRiI0M394dJOFFgNUYlDABknTUmVq30AjH1ATNesjeVtdPAjuVqyfEiOu3qSF/Wh6QrRA19oQegsJO3mT5zZilK9t/etq8kPYD/bfVsWw5DlsRcrfCa96up9ds0+SF0jeSehLlUohPdwyEMc2DvUVmPk1yy06dfLr8izMIK/HhJanw27Z7CE5VNrsHbi6YPh6IaPwXSQgVMWqH0ajjO5juRmttg615moBt2JdWfTG5AqbMlUxz29z4GkfRvNTpRfb3V62Uyt77oQJ0fdhmCPs+V2pmrd4BrFGJpBAclPx4CYSslFWs/MXAbSDC6ceiRi3AMu46Vgc9hQK3CK5Va1RxMgbueK+TsVb3IQY4EmQ7S32GeSUz/RrZT+BSl1WFepiU8tls/5aD3F/dbMFO+p9lqFKKna6b+Q/rG7bqKFsihydEG5SfuqbZUWW+PKxv7W/Yi/IR1vq9mTzxxXX4zA3zafQTEYZgRto8Ywq6TEdGynAQiB/H7CXUZIC6Lf8LEcYSXQmY5F9XfyyczwpdAN3WzrINdNCTu2HTOxpOX/3obSKR2tBY/nq+XBxgtEqugHeV/2YSq6ZJBxGFkfQkJ6fefx3xq38i/esCqLjfILm49KgRd0SkP0AtVOkcHKFl3o0EhnhLfYFma6+gtTp/FPNS6YAZwr1yiZyTLia5PjPEc6h71NVqIndVTBV6tvpnTfBoE93qlCuh15nGqnm2If0qFMluEUYixdUOPMNaev8nXfc5
 zh2QRGqf
 D3Ym5tpC+hyP7rDA7p6rRinaskqW1FEEAI/x+AesKN3jTI5eBa4vOgYPSPYpt2v18rzFF90APwD/5fLwbdC+FyvVBXPr3Ahnypaav132YAUJA6/b1iMwEjB++aKZ9ZH7R1adP7SV+z6u6NAd7OyNm+kQzHbIDzbyaLazLKq7bYz3SDEty1aY3VVcwMzHefcsL6prKLUUHbDTildBo8YT9RaTQcC55ie2pRWBEiniH/MyorzTNUFPS3oZWZoJc8aMH2V6RaCtz2CoxoEzZi+I0IgR4jc7Tib4q8BoEDcNr1SzxyseBzHxkeN0oic7zKg4TNBBhy7h7NZIo7dzci0LmEfzFdgjt33xsfcVSRVfobrQSZzRritDDP1VaIO17OVI/tqK84GW9yfuNkTAL2z/y27mWOoJ+LCY8r4VmPWgxhjnZfkO+zwfwKDMnm0JILCpO7Mbbpzr7II5bHmmSYc2shhWLCxWuxRWE9HOYQrnSJsJkLobZz5+j1tLWkTk7iYfxWd5OKvlFYhsGxQHTYrGN/WvWcl5tOaJDD9tBneFyWlQxy9h4nyjbbOclGzSBlncpgGQ7/7kPm4e3oxqNShfb2gMhP6Gw72jzVuO4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Record maintainership and mailing list routing for runs across
their uAPI headers, core implementation, and documentation.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0308f4f17cd8..9076380f04e7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24597,6 +24597,16 @@ L:	linux-rdma@vger.kernel.org
 S:	Maintained
 F:	drivers/infiniband/ulp/rtrs/
 
+RUNFD (CONTAINER RUN DESCRIPTORS)
+M:	David Howells <dhowells@redhat.com>
+M:	Jarkko Sakkinen <jarkko@kernel.org>
+L:	linux-fsdevel@vger.kernel.org
+S:	Maintained
+F:	Documentation/userspace-api/runfd.rst
+F:	include/linux/runfd.h
+F:	include/uapi/linux/runfd.h
+F:	kernel/runfd.c
+
 RUNTIME VERIFICATION (RV)
 M:	Steven Rostedt <rostedt@goodmis.org>
 M:	Gabriele Monaco <gmonaco@redhat.com>
-- 
2.47.3


