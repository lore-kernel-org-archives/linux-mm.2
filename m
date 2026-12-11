Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 929C7606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 01:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oHYpYCEy
Received: by kanga.kvack.org (Postfix)
	id A10416B05B9; Thu, 10 Dec 2026 20:25:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C0B76B05BA; Thu, 10 Dec 2026 20:25:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8FDBC6B05BB; Thu, 10 Dec 2026 20:25:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 403336B05B9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:25:03 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 99A95C08B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:25:02 +0000 (UTC)
X-FDA: 85529958444.05.3359F54
Received: from mta1.migadu.com (out-156.mta1.migadu.com [95.215.58.156])
	by imf31.hostedemail.com (Postfix) with ESMTP id 64A8320006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:25:00 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=oHYpYCEy;
	spf=pass (imf31.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.156 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796952300;
	b=5WrvsyTJX6HFrF+pFPNLwiICWyW+Q0oKhpJ0MxD9EhZA6oX6ksWx9Syo9JcDlh5pMCGDO2
	yf/UIUiFVhBO15hU8PTGDcu8XbUgh9P6iXc8/s0y5jwYX9jy4k6ZJdRudW/3pKaYv425Uy
	tNyvsBCwTrifLT5favA7HziLvSaBO0A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796952300;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yJvExbg5bFu5xQmOlkXPb0NuqpMQ95dd13zpUU6zaZk=;
	b=8DBda1RxlDglB+6vtU/fjuX/ZhvUr33rpJhhiTi5YwilPILI45TNBV+FcFoyLBFjbUjCQ/
	JYSgZBdvqPS0G3JYahuTfPFnp0z1cK/T/jQugSz/Fdoo2wweY9fC0R0mEB0BVhjCaIj9wv
	9JEY+zGvNi7GY4xY7iXtEmlRkx1mhLk=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=oHYpYCEy;
	spf=pass (imf31.hostedemail.com: domain of hongfu.li@linux.dev designates 95.215.58.156 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=OZegyzp6rLGKz1BDN7rQq28l89Ha1BEzjoGB0D+7Ofc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796952299; v=1; x=1797557099;
 b=oHYpYCEyDXKele7INMxjgvzgdgZFwxiRbktTTQChYWrJgg4V1ex+cNOWxl2Qrxxb2qa1euZN
 3ngMzL0Hc3m0I6ROXeTAvnFKShye5Ewn5xJP7FvarE0nC1Nle4D/xZMVKvjPh7vZ/NoDHoZ6Awy
 076IWp79ujhm0rGh0Bubow74=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f10f70d36846e010;
	Fri, 11 Dec 2026 01:24:58 +0000
X-Mizu-Trace-ID: f10f70d36846e010
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Fri, 11 Dec 2026 09:24:02 +0800
Subject: [PATCH v2 4/4] selftests: cgroup: don't report success when
 socket() fails in tcp_client()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-for-selftests-cgroup-v2-4-2b322c75c4d8@kylinos.cn>
References: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
In-Reply-To: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mike Rapoport <rppt@linux.vnet.ibm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Haifeng Xu <haifeng.xu@shopee.com>
Cc: hongfu.li@linux.dev, cgroups@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796952262; l=1339;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=mgCffz17uDS8qixGN3m8EKn4FLoweQOu5cIhrjNnJP4=;
 b=RyMIuEFIW676u8S9CWsqSqmPW4jsT3D/m5ZNstXQnu5UfAhXVtwdfnOzXOVY2CJoRTntvSHbe
 NXk7W16OndKBj7CW3YoR/UUsFoL7TcTzkLAdPDoxVa3Rnm2I1Cvmoos
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Rspam-User:
X-Rspamd-Queue-Id: 64A8320006
X-Rspamd-Server: rspam03
X-Stat-Signature: at9b1ge3qw7dbg57pqtretddau3hhbcw
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796952300-717462
X-HE-Meta: U2FsdGVkX18qq7uSk2vrkR5EO0KR7vspApyKKF5is6b/Mw4kMY/jkC2q7Cn5lF71vU8c4S5xmVFVNMGADVtAy/DN+99FSG2JwQHq/iJ+SNxDMvXDdKXGdKIiI/H02EIYZZ9fbIfD3CzqC42Rnwvr3anHWjGDnaGt+EyoH29+zvFnPWjQDiVZJDzuIwmZW6hcrBkKiZZeoo6w2gKb7XylzCpQkUTHnHWkS4sOhA22/Csnz2xSvmoiGnM7PavL1kAL8s5nkkNUX0/ToX1PFuTs0jtDpxaB1qBuYIt+WZ0Zm6whs5AgaEiL2AcvTIpNzwDm1oCi+SGGGH3tKpfFMHw75zZ+/Puo0GiPKZpgHB1IjaUY+0MAdO3CrKl0XFltzLhgHN0jY9w06aAm5E4mlTsnY0jL4dQWLM/+GG3QzDexflOOU8cHENi5yx9NLtjNIO2CVruMt//O1oUuZ9k5qiE1J2vTz2rFQbDy7pPny7tCGEmyZHZW9rHezGYZjBS23ySl19UqFUV7UPdCp4IUkIjVH09XOHMzaLFD7kyc+KLP0PUmMExQpYUX2wMnOZMcSaTDtObCyXJ7I4nT942ENAino5nHHJH/FwiET0udfzSiZoalB8BKdQm801I7T68dtFmWyAqmf4HcZ09tgsTh9IBhlhQr60PEdF1DT0WYYSKVU9rZxRlh/rLjOznjUK57PFUr46WeyesavQDATVc8peLvSIRQL6zVf9xMNQa6OVT/MOvaDsMG9yboRUr+wdvrTPHuaMHpSMqx24HmepQaAjV9BoyiJV0AH+u/pAjMFhfWbn0ubebDJCZVOSm0WYAW8EHmvsfpMRXlhPVgwHLzBu7FbSygSWutxbB6GuRdpMheNDx0rtRt6AsjRW48gokhX0c3QT6fEMcbGs/3wo8AW+5qVsYJQvxAvL5qg1DwxwpKKWK+gdsYIBTat/6r5anJTXNg1LlMldm5qIpZGqm0U5C
 0jaCB7s6
 b9HmG2FgbqcOTpdf9mzHeU/up6nc0E5bRbw1v0Ei3e/i3PU9hWrHJWfu1lU0j1dp3IsvnzjQexIJNgdhT+XOqt01c3JX93bjwn7zFu0RgOd5qpd+OSKlH6WdFaQUAqVPgOsWwkwGAjNER1ch7jLbsw9nM80T/XHzY1Z52fhht/UTwYsiopWNvcD/GhOiItMPyq+De8Z0lBftPfA+BRND0OY83n+XQFrVxxAeZkYAfjxcvmF/dxwcU6zBONS8zjQexJ/zZi127eTnrvAwG3rStpW4JMXbp+VtyoJ/oQNYqVPgSiJe1OgW+1t2zm+FY7dwCapO2xGWApGnb5KmiibiIViHtDtytKStGkQizn42Q6TuFa0GYZzITwq7YHnXs31P2Xi0LawLwfWs0h7Z6hYTQJD/8FDkuxF2iiX5LvGQnM8pcqlryq1/kN1VrWzbuU0TamiCZE/VxxGDObtE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfu Li <lihongfu@kylinos.cn>

getaddrinfo() returns 0 on success, so ret is still 0 (KSFT_PASS) when
tcp_client() continues with socket(). If socket() then fails, the
function jumps to free_ainfo and returns that value, so a failed
connection attempt is reported as KSFT_PASS. test_memcg_sock() then
trusts the result and calls waitpid() on a server that is still blocked
in accept(), which hangs the test indefinitely.

Reset ret to KSFT_FAIL right after getaddrinfo() returns 0, so a
socket() failure is no longer reported as success.

Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index 4407610a002b..7aa87c6dfe50 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1350,6 +1350,8 @@ static int tcp_client(const char *cgroup, unsigned short port)
 	if (ret)
 		return ret;
 
+	ret = KSFT_FAIL;
+
 	sk = socket(ai->ai_family, ai->ai_socktype, ai->ai_protocol);
 	if (sk < 0)
 		goto free_ainfo;

-- 
2.54.0


