Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89AD660A3813
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 23:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dCKWbmg2
Received: by kanga.kvack.org (Postfix)
	id 0CBDF6B05FF; Thu, 17 Dec 2026 18:32:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0554A6B0600; Thu, 17 Dec 2026 18:32:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E86A36B0602; Thu, 17 Dec 2026 18:32:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 705456B05FF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:32:31 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C1C911C3CBE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:26 +0000 (UTC)
X-FDA: 85555076292.18.6DAB3FD
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	by imf30.hostedemail.com (Postfix) with ESMTP id EF2AC8000D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:32:24 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=dCKWbmg2;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of 3B3EkawcKCNo7C6N9KJCKKCHA.8KIHEJQT-IIGR68G.KNC@flex--bgardon.bounces.google.com designates 209.85.160.72 as permitted sender) smtp.mailfrom=3B3EkawcKCNo7C6N9KJCKKCHA.8KIHEJQT-IIGR68G.KNC@flex--bgardon.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797550345;
	b=TbWtI70XdOs5/TWydhbft5NeOe0rduLGH+3lZL6oIfod6vX7YOGEKIURCA59YG1bV1lgR4
	z0jco9YYEN6DEQaf6xtNFuRCDB+n8aaL/avn2Xcc4F2B95adSwSi+IsvYNG/JL9/utl7fQ
	a+qcwZb/d3Xnaiq7FuZx5qNZaOIAUIE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797550345;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CCcQpcsOjylmvFLchWfHRRIGpxo+ZG/w9H8ZHFTfWG8=;
	b=H8lMuM2tsolyXkZn/1b7TOi7LF05iUHYyCjzcNmT/BPhMEuAztoKPyXK/fyRVhlD+6ZeXE
	yy612/WdwjgdAQvK5+kxxkbgbodXbEZ/qndSDRy/ZfBNxov9ink98B9ALg6XpyFjNl+ceA
	16tqAqo4hAdadn+wLI7ld++SM6xFaVI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=dCKWbmg2;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of 3B3EkawcKCNo7C6N9KJCKKCHA.8KIHEJQT-IIGR68G.KNC@flex--bgardon.bounces.google.com designates 209.85.160.72 as permitted sender) smtp.mailfrom=3B3EkawcKCNo7C6N9KJCKKCHA.8KIHEJQT-IIGR68G.KNC@flex--bgardon.bounces.google.com
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-49e379ab077so1200181fac.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550344; x=1798155144; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CCcQpcsOjylmvFLchWfHRRIGpxo+ZG/w9H8ZHFTfWG8=;
        b=dCKWbmg2QC935VWk9CtpHrMl4p4Zt9iMxCNktaSgBiVIXjuQpyohmHZg0Au95k74ht
         RDDnQeVSpKIb/6zEiA393r9ksT/mfiH0ueIqFB3LDSRH6/dkQ6IgrLtmbCbKlcrnwnR4
         cf/bCupNBHKqpXyw1q7SyH7Eovo22LHip7hXvr6YeSxnwVnc4zmJiN1nXIYR7VNsbpCn
         bw+c9YzNkvMducE10yl6uIoz+jdphoIfl2FD0Mgwmmo9wpnakuyWBabc8rM6oeLKadNN
         1x8V3RNXD80MGNkNCjyWWYmHmmZvkC0ONIo435/+1okgrtxC3t17RDoIajPcwboq9iWd
         N/LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550344; x=1798155144;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CCcQpcsOjylmvFLchWfHRRIGpxo+ZG/w9H8ZHFTfWG8=;
        b=PVoRBkFIuFlL2VbboOYaUsBBDr0sC95ThWs45/ox/JmkNJkVlfxuZtWOHWguHBQOJO
         hWMJQIajgL6YiZxANZJWtRYyjKgewlYGSiUTPXYMzyoufTK0JZjXRBscsx96ItUf5suq
         ihJOlRWZRCesJI9ID27XERWLERpsGipk12vu8xqTdjHxXu0sGuNavpCUCTsw8n51Ll3p
         WV4YZzgMFP56yI60YlAic4QFtm9jN4IRkdEBE+cKxkXD70cO8pLUIufx/ngU+RzxroU6
         W9/I39pWo4gV9c3wwB/SuPZF1zbbLpclcyWxwDaMIWmfpomrAL9205b06fuU/ncwJqVv
         qQsA==
X-Forwarded-Encrypted: i=1; AL+hErFeVdU9wwSTgwYLUDaURV2edosV2CXLpVs52yzuWI+noGDfw4gO1tPb/iBuTxXu+GwbLZ84oSr3SQ==@kvack.org
X-Gm-Message-State: AB4q+uGTJjWwhJ/g2MrcJ/2z7OiN6hyODspovZxbaGcxF3rQh+3MdcGj
	gzquKElyslI0PKiz4zMEW1uzQ3MMBN5O53EFh7tJebLMNne0R312+r0vxZW3kqtHRmoNQphdhgd
	ZONJGLNN7uw==
X-Received: from iouo10.prod.google.com ([2002:a05:6602:124a:b0:9cb:8099:40ad])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c1cc:b0:4e6:db9c:9a7c
 with SMTP id 5614622812f47-58272969fd1mr2793188b6e.63.1797550343558; Thu, 17
 Dec 2026 15:32:23 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:31 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <81cebb84191db784e6c6a5323acadb58a79236d6.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 02/36] bpf: fix -Wunused-value warning in
 register_bpf_struct_ops() stub
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: hmm3h8yn9hqe1on5id7yrqtsrrk8h994
X-Rspamd-Queue-Id: EF2AC8000D
X-HE-Tag: 1797550344-385922
X-HE-Meta: U2FsdGVkX1/ejwtopGClJyNnrhe5QNSHnQSqtgBh6XTK0SNtlZLTPa36UseuqHIxURR+p9o3clm6KCnR75fCmDMPp6d5EHVYnxrKsnnp3+1oij1o/96LBzuU8hDB2qAUwi5J7AHhOh16u+9BcTZ6wiKS1VCR/I8G4S94wP3IejN+rJYl/vVDwMusJpUtyBrVvVSeU4QjO4TNjkXEasDeV06lDTqqijveGGk9y03sQVvsygIpeucyOvmFCLnstQ2TKNjvLUQZocXcFSVXNKNpzYEdzKHfm44kpQSLDS8+h64P/rEEOXTjK8rGUZA6JEwAAbMbF0QrvVM4Vompx/WDKjCrXcFwWueD9E7gJJebGqm1C5fO3jqUNbWKczSJQrkW2ug0Im2HYean9fHxNAq2Ho10tMySXLbEkRiJjOun3cdSiWUoG+liG50eTO9XO9g8MYVIdTGWnI/1RhML1C6b7fSctNTYC+/G6h9yu8CpkktTc+3G680e8w3YvxQnpY+m4AvBAI3wu7B/hP2FlgMB1wSvGqTFg1y78NrfYYfsKROB4HLeqf6GIq1qXc4Mm1An8vfdhvYOU7i6nN6JJfSv8Xo2GSG48iBqQhLZ4ZWFI4N+BkHAG09nscfQ9m99rsIl+1ePVgspMKY/7ed/7sBt6zdN5hV5nywtFnTKwo6ZXaieUjBPqKG+6/+40gkFhAjOpskzzWj+QtDaJNHxNdzX4Ef7HHnQ+4AhZyl/A4xmQmfRvmeK2EXKQDWPgU17O2q6I8DAompI1xWVnofHfbhbM1AKvzfF1VKUBpz/3hNkzRXWweYIf2lAL61kGtEltm4OyWlPQcdA2n/RveDQ1cfjoxORVoqJfQO9Lh9ZSs8o9E0aBv8IiJdHhNYkzZVk10ysQic0s9pgGpQmpbL1GZkpRgoMdcVab58qYTsORCI9ItKeWyJFr6WwQFanois62hJ+Xhg2BwHS4knXtMbRl1Y
 c6sUoMi8
 JyM//Vu98JxUWJiqnNOXfFBIcO+1bWYewMt6+/73hySBrPfll4W/cD8+HzQAZ1BSbv8i87M9Yv0hjQtYgPhU7eErRZKt9xkg3fbKG9Iw/+rIW5GRqAKpbp8HmGXt0hoircbQPL3f3GoP+hfcRSoCKJgLljCyWCGeJUXL0c+z0XGmyGFjGDXjEvEK2sfJMMogv+uvbaC1m7OnHSlRg/BWDCqvCMsEyfeSMOzCPX3C3sAgZRqTDw+ZjyNP3/uhxdBEpLtfg9YW+INLWRIqZ53QErtNOiXkbgRXAGuLwmZxKWB4httc3jeteaAdHfWxbpNQRunysnLHozFtnVHQ8jQXiya/ErZxVe/+hvppszus1CpMwO1tnAwGis9J4xpCs4XoVZLRZWKlYziJZADIvXt0GnCptG9kUINlBokHiFZ1wz+ElZWHEwiGwTimWgxaCxaFmW+yamFtfJfVRufBiTAuMWMqeNBuB8UcoAOUottEO0neNUqHPnvZYwYIypu5vP7Zxo8fQXgnVNNhv/vjTZ7sbiMg+xw9Fu1PEDoubh5Mp+mgrSj5iaq04AKefxcHEJVkwEFVjqu0nq8RGCFPhd9VD3Jd6uVsqhL1Tffhx1sLBiWLOu/6D3hLLRJxqLoVRNCyRqBNDa6XU+x5sS15uj3jsoQFfj4D9gckstPcYXZsF3cK+2te2oGJ/KCzaTH4uZIOvMdLKK2F9OG82VibymuI6y738o8mHVd6aDRve4A3BQidAULZnFXut6YrubXwmhXhhafEqajupo27pRBchkjJS/pv29eH8EgTkw1N8EQmQ79rVi5dApO1yoxjTmF9jvXrtG3GYNDwn/BnqceRWBGU+k0M1QCohWQrIieHXvnN5HO1s73t/mg0vwaWd526avdNQAc2bAhroIHoGmbBQFp2XYqtF+3mdthVAlvVvDXGNt074w79bAOKcEnp/0olRMgx+03Lq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When CONFIG_BPF_JIT is disabled, the register_bpf_struct_ops() stub
macro casts st_ops to (void *) instead of (void), causing GCC to emit
-Wunused-value ("statement with no effect") under W=1 when a built-in
caller invokes register_bpf_struct_ops() on a !CONFIG_BPF_JIT config
(such as nios2-allmodconfig).

Cast to (void) to silence the warning.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261203132803.GZKi3lWU-lkp@intel.com/
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v4 -> v5:
- New prep patch fixing W=1 -Wunused-value warning on !CONFIG_BPF_JIT
  configs such as nios2-allmodconfig (kernel test robot).
---
 include/linux/bpf.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 2b2d7df14575..5778967a8758 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2544,7 +2544,7 @@ int bpf_struct_ops_desc_init(struct bpf_struct_ops_desc *st_ops_desc,
 void bpf_map_struct_ops_info_fill(struct bpf_map_info *info, struct bpf_map *map);
 void bpf_struct_ops_desc_release(struct bpf_struct_ops_desc *st_ops_desc);
 #else
-#define register_bpf_struct_ops(st_ops, type) ({ (void *)(st_ops); 0; })
+#define register_bpf_struct_ops(st_ops, type) ({ (void)(st_ops); 0; })
 static inline bool bpf_try_module_get(const void *data, struct module *owner)
 {
 	return try_module_get(owner);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


