Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BF54606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 22:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdYMTVZ8
Received: by kanga.kvack.org (Postfix)
	id 584BF6B05B7; Wed,  9 Dec 2026 17:50:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50D496B05B8; Wed,  9 Dec 2026 17:50:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D46B6B05B9; Wed,  9 Dec 2026 17:50:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 16E6C6B05B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:50:45 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8E058805C5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:50:44 +0000 (UTC)
X-FDA: 85525940808.03.D9C6668
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	by imf27.hostedemail.com (Postfix) with ESMTP id CA6F240005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:50:42 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YdYMTVZ8;
	spf=pass (imf27.hostedemail.com: domain of studyjinhuang@gmail.com designates 74.125.82.175 as permitted sender) smtp.mailfrom=studyjinhuang@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796856642;
	b=y5TYB6RQmPJf4lbGV8akgzmi6NHU6frgQtSVX3ZKCS+DW/2JPJGV3TAiWust7t//SnXw8a
	8kqW7XMvL44XrmUfOx51KwwYF5/yYzCRP1LKV3TX8ZpRIxFqELE56kIotZH0DIuwMyfruW
	KwPHGxTsufZzb2kGZu3gwo4lk5+/hOk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796856642;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=oWfGA/aUI2IsXTQD7k6/qlp1SA6IzC6LyrQURqQz350=;
	b=V7lMN3hdT59Zv1uiHh7YRQi22FGRH5KuJh+UhEWLJtvRTB4PwvtQDvrcMuxDv8dJmo6EUy
	Fzx27GByVRe/XCFEnZMt3CbyIw5fwO3wI8R6VvGlTSfRl9HptX2yR85auoAObaVHe71RRp
	HwXYCVKnea5UB+OpLpjRy593nPBTD94=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YdYMTVZ8;
	spf=pass (imf27.hostedemail.com: domain of studyjinhuang@gmail.com designates 74.125.82.175 as permitted sender) smtp.mailfrom=studyjinhuang@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386d1859e1cso311888eec.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 14:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796856641; x=1797461441; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oWfGA/aUI2IsXTQD7k6/qlp1SA6IzC6LyrQURqQz350=;
        b=YdYMTVZ8jN698COmPNet2cjL7TL2Mf6cSLkBTjz2V00BzT60Ga/g+rnj4bNWrm9UXq
         fF0W8IlnfSw+vrcq4gBuW/EdP6Y8gHHK/rRaDQeAjiI7j0CHd+mM11pjnLy9FDVUIqg2
         D7QUiQGh1nPoIEr2dMozNlnKNM/vK9hyxFG79txjLzaKg5jnC/tmUAOn6g9lNWVUcpW5
         Nam+6/drROrz1XzS2DtSVY2db/jxdBSWl8s0zixyQuwcla8GYnssUrJP2GhQDOtu4Zba
         SQ+7ZQE7mIS30P0duJvC7T//IzS7p6hKxszIeKaQNDoqQGkaMiHGoqQGZNokCN53TvEV
         Z1MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856641; x=1797461441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWfGA/aUI2IsXTQD7k6/qlp1SA6IzC6LyrQURqQz350=;
        b=xAqb6OnBu1QELOdT4TqZdQUa0Tf+KrgxBvjkSi+nH+GjaLTJ57dfwbriKD7tkqgWyZ
         Z930wnGgxsIynfinw+paOP49T/mlg0fD+PQHROsCDqph4o1VOzsgCfKXv4CbWCwbMOlm
         J9LfuFGBmemAEFGjF+8phLWjjDIJV7JYGJqZOmIlDAhYEJaiSsP5ZMH6NawGxUOtUXY7
         2rwtlI+fn41ArsHxekcZSvGB7aKU4Sd4ZMYhLCEgx46HRWNaTIoOcV4C0CYlrdd03v9j
         fA+HUp1rlx1D95wBY1EytWgB3iunIhFqkW+ktu4oU/1kluhe63DxcEZ1pB9iWDQGhVhP
         MAHw==
X-Forwarded-Encrypted: i=1; AL+hErHyp2PVcnP3JEZNYBxkVGZMh/WSzPyeCKn3qc0DgT8CutXJcYrJj9uGw8hysBceifTQG7oBAuL0pQ==@kvack.org
X-Gm-Message-State: AB4q+uEl9cFcCHvcnRz7aMDlD0oCtSgRJZbwQY+mHzbpN0iNxMTJ7Xav
	yvWryH/Z6ocLNdQ89nz/E3sHXLYQ+K2Kvgxa1oTxsie7hKOSgjD/aGyE
X-Gm-Gg: AZFdTZdRL80vgVXwy9DtubUj8GZR3UwxVdCB2xeLy1D4Plm/9F3Pc3Ex8qUUw4s5a8H
	GGMK0i5YEFDskB/wUCgtHFikKsM7yR/aFqPVNEpEKdeKzy2dF0CpiY+v8eXuTeYZ/AjT/9FZLQ8
	vl1EVjTigUPMdXMEKt1csbPER9bhurbCKP4Hzlka8UGo4TpOGLT7rRJ+KuiUG+rLqA30OHwxppn
	iD3i6wm/8j0HsB7AaoFaX/TInTpSRlQS7k1nx0j2rWFiaxX6OZdFpBOHPdoC6VRDxJfjmlM224C
	Fg05RfLJy7t44F3p89eg8XKVFwfsdsrjViCXFABDX/v6Uw09cYa9s+7smKYzfvo6j+VTcXEvk4m
	XfCpqaRAc/ExyGMEX5bIRG0Sns8VjqR8ra/YIha4KOIce7PkE7ky2fdkSJ5HcZjGdM02MuSqCAK
	eI9U15bUA/KbnkgNAXgt1gaurSCJHXOidsJEkX1kOmS0jDYXAJWJHjluLnyOzQJ1lkdPz+rlzi4
	xSk68Sa7Iglxdku81wldzjWIO756n/78nzTpip+yukFrpYqzeBvV4/e3o/5j8fgQXm2tI5b4Jrb
	Af0tmz8dlYEmVAMjNZvzx92eYRyN2gOqMVlty0Gk3txa
X-Received: by 2002:a05:7300:dc0d:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-389ccaae631mr1171988eec.3.1796856641345;
        Wed, 09 Dec 2026 14:50:41 -0800 (PST)
Received: from jin-INTEL.cs.utah.edu ([155.98.68.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm11062141eec.23.2026.12.09.14.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:50:40 -0800 (PST)
From: codingjin <studyjinhuang@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Shuah Khan <shuah@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Konstantin Khorenko <khorenko@virtuozzo.com>,
	Waiman Long <longman@redhat.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Jin Huang <studyjinhuang@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] selftests: cgroup: fix unreaped tcp_server child in test_memcg_sock()
Date: Wed,  9 Dec 2026 15:50:26 -0700
Message-ID: <20261209225026.714127-1-studyjinhuang@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: CA6F240005
X-Rspam-User:
X-Stat-Signature: rrh7useb4nhuy4b96eieibe91re4z3pu
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796856642-439822
X-HE-Meta: U2FsdGVkX18GcSzGHXPPyc7O0JlTSCK6X1tQ9ZqxC9k5Ti+4irzcrJ79sXYqA8foWCxtqZpu+JFWzJr1Tt33rEi1uUqx+bNL279xpoeZhgfYmG0kR5PQanKyJwWjDFCJm9Ruu9fhX6uAyvaqDk+GLG4vHkNck8kOnAsa+7iSvLBNCexTjPHDA0Rr+1TnCBRjA3Ah3XEs23uvWF5AimBcae9FLU9dueRjJBPWdgopindVlX97w1rlGAd6AOFrYiFXVsyTnm1Y3X6cfYsbdE5LEabpsSlXkWoQI4DJZcXJmmzw+iTzm51OwCsp/lfQsqaU4BoyBXasnQGM2zNUNMedloMQIg0+Zt6BYqpDPNv0AHQBre/+/yTLcccIMgKb/EDWvDYUvy5YzxLQPjJCqfWncBLJ+MIDLOywTlkxy0hvzkV3eikKAfu5GRtceK1TqqXaEoeqZ8l1qI9WycyhOsGO2ZF6Bh4YkKsEMijRDcDyy3yDxFv81uwgt5apgkiGIs9nshdrU8ISDUSIHlt+kli4jiQ2Py0rON41i62E/dinMcSP0BeXsgGf+LXDYRCAODXp92h+7dj+lOI8NjSgBv8+e1CCqvy0Um9tBwiWPSYEn9l2EGrSPmP8FriaJDEXmyDsFpQ2nY5Mq/YoJ98q/q3Iw+70b1DmKzSb+XLvgFh5JfyY3xKTvF5tBGh809/T5ToHXWITjrnLuF3w29N+AmdF9q7NweXo+6YaDwqeVT/Qdbi9rJgv1UPt6tLkh3Tr8MTHDNqF9De6wWMBZ0pT8YxcIS05vw68j0r7Pd7fQMytjV7LoYIKwLu6vyHKBlIvj4Ex7l3ALP38saSPlg749BTB/nXND9hWqfAyso8I85kcWLZ9+S9MLnWePe23btM0JNw/ICtSPkDKAUjiugaBPFLad1GkojddD9xOsRT9RegydoceMNruIVdCddGBBL7QQR+x8Nk/w56D+DtmqtZAsSv
 M3PgJ6V1
 Unp6zUKiEkNXK2mP23hiTzxkqhbzzPh3MR5B3bvOoV7ow7jORWiM5yV/++XyK6IdtKD4tYZ1xe+HLmcPIeHL7rsAXpQ+SSxKURO53rmg3AyT2Yf0XvX00NtwTDt2PmLsPzDhBOoRxT4xTpXLU40wGwMC4jrLWlUZbfKbK41gobUNVydkKHrrpfEH93vBRantTwtFJfSGbOG1BgNpfiL9FpafN0S8kH/MvuYdzfXlAkk9AaMxGudmw474orwPSRVCTj33wSQ01jaPllc+jdEfFRIzIscIiZnoU51HCZdQn4vL1Hn3sXiE65uZx8gUO0Tfj47nrHl/dKoduVvGBCV8lpaBWxmVhPXFhGlYvfDP71D1Er8c7h8SfuOTczZm/JG9oWxT6lSydjslP7QK1wH712dTFb3Yt5BNKDCGqXih1vonJ2iFV24Krlq8dFRLQR0fPAr3O6ZDmO2tlnqwE3VfBhIvZm7M/haqoKg16bUzOLQEzQBrdPHHeEEI/UeWKElh2pe4Il94pg3T/kCwQJHeKL78csGv6sbFzPNlAIGnAUJ8pWqRUQw2hxy4OX33rxoVrR01guhZnr4FnuPMHwxV6GEZVnd0uYXOHtTzB0DKX2X+V70Pj6xX51IvWgLIqvpGB5gFAThaCc9HVFkjemKuUM6vxK4chpbPHj1N0ncbZfPoX8sDFwNjGkcWI6g4OfSrNyB5O9VXzCZN/vyjN1duDzA0ghYeFRzsfEI39EkAZfWbvijIvN8Hf2FNH1tF9C3L1ywyv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jin Huang <studyjinhuang@gmail.com>

test_memcg_sock() starts a tcp_server child with cg_run_nowait() but
reaps it only when bind() fails with EADDRINUSE and after tcp_client()
succeeds. The other exits taken after the child has started jump
straight to cleanup: a short read from the ctl pipe, the EAFNOSUPPORT
skip, any other socket() or bind() error, and a tcp_client() failure,
where the server may still be blocked in accept().

cg_destroy() kills what is left in the cgroup and removes it, so the
cgroup itself is not leaked, but the child stays a zombie until
test_memcontrol exits and keeps the removed memcg around as a dying
cgroup until then.

Kill and reap the child in the cleanup path if it has not been reaped
yet. Reset pid after the existing waitpid() calls so that cleanup never
signals a pid that has already been reaped and may have been reused.

Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-68cf6348-7dde-41db-a48a-cef654f8cd98
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
---

Tested on x86_64 with a 7.0.0-43-generic kernel by forcing each exit of
test_memcg_sock() with an LD_PRELOAD fault injector (tcp_client() connect()
failure; tcp_server socket() EAFNOSUPPORT, bind() EACCES/EADDRINUSE and
listen() failures; an EADDRINUSE retry followed by a pipe() failure):

- before: the ctl read, EAFNOSUPPORT, bind error and tcp_client() paths each
  leave the server behind as a zombie (the cgroup is still removed);
- after: no path leaves a child behind, kill() is only sent to a child that
  has not been reaped yet, and every path reports the same PASS/FAIL/SKIP
  as before.

test_memcontrol tests 1-14 pass with the patch (the inotify tests after them
block on this host kernel independently of this change and were not run).

The patch applies to mainline; on the cgroup for-next branch the first hunk
needs "git am -3" because of 79922ba71c83 ("selftests/cgroup: convert
cg_read_*long*() helpers to s64") changing a context line.

Tool use: the analysis of the report, the fix, this changelog and the
tests above were done with an AI coding assistant (Claude Opus 5.5 in
Claude Code).

 tools/testing/selftests/cgroup/test_memcontrol.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index bb673012dcf0..471f081d1c55 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1419,7 +1419,7 @@ static bool memcg_sockets_disabled(void)
  */
 static int test_memcg_sock(const char *root)
 {
-	int bind_retries = 5, ret = KSFT_FAIL, pid, err;
+	int bind_retries = 5, ret = KSFT_FAIL, pid = -1, err;
 	unsigned short port;
 	char *memcg;
 	long sock_post = -1;
@@ -1464,6 +1464,7 @@ static int test_memcg_sock(const char *root)
 			goto cleanup;
 
 		waitpid(pid, NULL, 0);
+		pid = -1;
 	}
 
 	if (err == EADDRINUSE) {
@@ -1475,6 +1476,7 @@ static int test_memcg_sock(const char *root)
 		goto cleanup;
 
 	waitpid(pid, &err, 0);
+	pid = -1;
 	if (WEXITSTATUS(err))
 		goto cleanup;
 
@@ -1496,6 +1498,10 @@ static int test_memcg_sock(const char *root)
 	ret = KSFT_PASS;
 
 cleanup:
+	if (pid > 0) {
+		kill(pid, SIGKILL);
+		waitpid(pid, NULL, 0);
+	}
 	cg_destroy(memcg);
 	free(memcg);
 

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.43.0


